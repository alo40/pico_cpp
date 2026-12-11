package SolarMonitoringArchitecture {

    // ---------------------------------------------------------------- 0 General
    package Solar_General {
        private import ScalarValues::Integer;
        private import ScalarValues::String;

        item def VEDirectBlock {
            doc /* One complete VE.Direct text-mode block received from the SmartSolar MPPT. */
        }

        item def ValidatedMeasurement {
            doc /* Measurement values from a complete block whose modulo-256 checksum is valid. */
            attribute sequence : Integer;
            attribute battery_mv : Integer;
            attribute panel_mv : Integer;
            attribute battery_ma : Integer;
            attribute panel_w : Integer;
        }

        item def PicoUSBRow :> ValidatedMeasurement {
            doc /* One validated measurement row published by the Pico over USB serial. */
        }

        item def RawSerialRecord {
            doc /* Bytes received by the Raspberry Pi from Pico USB serial, retained unchanged. */
            attribute bytes : String;
        }

        item def ProcessedMeasurementRow :> ValidatedMeasurement {
            doc
            /* A processed CSV row. The Raspberry Pi logger supplies the timezone-aware timestamp;
             * the Pico supplies the sequence and measurement values.
             */
            attribute timestamp : String;
        }

        item def SynchronizedRawRecord :> RawSerialRecord {
            doc /* A non-destructive Mac-local copy of a Raspberry Pi raw serial record. */
        }

        item def SynchronizedProcessedRow :> ProcessedMeasurementRow {
            doc /* A non-destructive Mac-local copy of a Raspberry Pi processed CSV row. */
        }
    }

    // ---------------------------------------------------------------- 1 Requirements
    package Solar_Requirements {
        abstract part def MonitoringSystem {
            doc /* The solution-independent subject of the solar-monitoring requirements. */
        }

        requirement def <MON> MonitoringRequirements {
            requirement validPublication : ValidMeasurementPublication;
            requirement independentLogging : IndependentEdgeLogging;
            requirement readOnlyDashboard : ReadOnlyDashboard;
            requirement localAnalysis : LocalOnlyAnalysis;
        }

        requirement def <'MON-001'> ValidMeasurementPublication {
            doc statement
            /* The monitoring system shall publish only complete, checksum-valid measurements. */
            doc rationale
            /* Invalid or partial VE.Direct data must not enter displays or retained datasets. */
            subject system : MonitoringSystem;
        }

        requirement def <'MON-002'> IndependentEdgeLogging {
            doc statement
            /* The monitoring system shall retain raw and processed data on the Raspberry Pi
             * without requiring the Mac to be available.
             */
            doc rationale
            /* Continuous acquisition must survive a disconnected, sleeping, or powered-off Mac. */
            subject system : MonitoringSystem;
        }

        requirement def <'MON-003'> ReadOnlyDashboard {
            doc statement
            /* The browser dashboard shall read processed Raspberry Pi data without accessing
             * Pico serial or modifying measurement files.
             */
            doc rationale
            /* Visualization must not compete with acquisition or become a second data writer. */
            subject system : MonitoringSystem;
        }

        requirement def <'MON-004'> LocalOnlyAnalysis {
            doc statement
            /* Jupyter shall analyze synchronized Mac-local processed data and shall not initiate
             * network synchronization.
             */
            doc rationale
            /* Synchronization and reproducible offline analysis are separate operations. */
            subject system : MonitoringSystem;
        }
    }

    // ---------------------------------------------------------------- 2 Functional
    package Solar_Functional {
        private import Solar_General::*;
        private import Solar_Requirements::*;

        action def ReceiveVEDirect {
            in source : VEDirectBlock;
            out received : VEDirectBlock;
        }

        action def ValidateMeasurement {
            doc /* Emit a measurement only for a complete block with a valid checksum. */
            in block : VEDirectBlock;
            out measurement : ValidatedMeasurement;
        }

        action def PublishPicoRow {
            in measurement : ValidatedMeasurement;
            out row : PicoUSBRow;
        }

        action def DisplayLocalMeasurement {
            in measurement : ValidatedMeasurement;
        }

        action def RetainRawInput {
            doc /* Preserve the bytes received from Pico USB serial. */
            in serialRow : PicoUSBRow;
            out record : RawSerialRecord;
        }

        action def CreateProcessedRow {
            doc /* Add the Raspberry Pi logger timestamp to the Pico-owned values. */
            in serialRow : PicoUSBRow;
            out row : ProcessedMeasurementRow;
        }

        action def PresentDashboard {
            doc /* Read processed rows without writing files or accessing Pico serial. */
            in row : ProcessedMeasurementRow;
        }

        action def SynchronizeRawData {
            in record : RawSerialRecord;
            out localRecord : SynchronizedRawRecord;
        }

        action def SynchronizeProcessedData {
            in row : ProcessedMeasurementRow;
            out localRow : SynchronizedProcessedRow;
        }

        action def AnalyzeLocalData {
            doc /* Analyze an already synchronized local copy without network access. */
            in localRow : SynchronizedProcessedRow;
        }

        abstract part def FunctionalMonitoringSystem :> MonitoringSystem {
            action receiveVEDirect : ReceiveVEDirect;
            action validateMeasurement : ValidateMeasurement;
            action publishPicoRow : PublishPicoRow;
            action displayLocalMeasurement : DisplayLocalMeasurement;
            action retainRawInput : RetainRawInput;
            action createProcessedRow : CreateProcessedRow;
            action presentDashboard : PresentDashboard;
            action synchronizeRawData : SynchronizeRawData;
            action synchronizeProcessedData : SynchronizeProcessedData;
            action analyzeLocalData : AnalyzeLocalData;

            flow of VEDirectBlock
                from receiveVEDirect.received to validateMeasurement.block;
            flow of ValidatedMeasurement
                from validateMeasurement.measurement to publishPicoRow.measurement;
            flow of ValidatedMeasurement
                from validateMeasurement.measurement to displayLocalMeasurement.measurement;
            flow of PicoUSBRow from publishPicoRow.row to retainRawInput.serialRow;
            flow of PicoUSBRow from publishPicoRow.row to createProcessedRow.serialRow;
            flow of ProcessedMeasurementRow
                from createProcessedRow.row to presentDashboard.row;
            flow of RawSerialRecord
                from retainRawInput.record to synchronizeRawData.record;
            flow of ProcessedMeasurementRow
                from createProcessedRow.row to synchronizeProcessedData.row;
            flow of SynchronizedProcessedRow
                from synchronizeProcessedData.localRow to analyzeLocalData.localRow;
        }

        occurrence def FunctionalTraceabilityContext {
            requirement requirements : MonitoringRequirements;
            part functionalSystem : FunctionalMonitoringSystem;

            allocate requirements.validPublication
                to functionalSystem.validateMeasurement;
            allocate requirements.validPublication
                to functionalSystem.publishPicoRow;
            allocate requirements.independentLogging
                to functionalSystem.retainRawInput;
            allocate requirements.independentLogging
                to functionalSystem.createProcessedRow;
            allocate requirements.readOnlyDashboard
                to functionalSystem.presentDashboard;
            allocate requirements.localAnalysis
                to functionalSystem.synchronizeProcessedData;
            allocate requirements.localAnalysis
                to functionalSystem.analyzeLocalData;
        }
    }

    // ---------------------------------------------------------------- 3 Design
    package Solar_Design {
        private import Solar_General::*;
        private import Solar_Functional::*;

        port def VEDirectPort {
            out item block : VEDirectBlock;
        }

        port def PicoUSBPort {
            out item row : PicoUSBRow;
        }

        port def RawRecordPort {
            out item record : RawSerialRecord;
        }

        port def ProcessedRowPort {
            out item row : ProcessedMeasurementRow;
        }

        port def SynchronizedRawPort {
            out item record : SynchronizedRawRecord;
        }

        port def SynchronizedProcessedPort {
            out item row : SynchronizedProcessedRow;
        }

        interface def VEDirectInterface {
            end source : VEDirectPort;
            end target : ~VEDirectPort;
        }

        interface def PicoUSBInterface {
            end source : PicoUSBPort;
            end target : ~PicoUSBPort;
        }

        interface def RawRecordInterface {
            end source : RawRecordPort;
            end target : ~RawRecordPort;
        }

        interface def ProcessedRowInterface {
            end source : ProcessedRowPort;
            end target : ~ProcessedRowPort;
        }

        interface def SynchronizedRawInterface {
            end source : SynchronizedRawPort;
            end target : ~SynchronizedRawPort;
        }

        interface def SynchronizedProcessedInterface {
            end source : SynchronizedProcessedPort;
            end target : ~SynchronizedProcessedPort;
        }

        part def PicoAcquisition {
            in port veDirectIn : ~VEDirectPort;
            out port usbOut : PicoUSBPort;

            perform action receiveVEDirect : ReceiveVEDirect;
            perform action validateMeasurement : ValidateMeasurement;
            perform action publishPicoRow : PublishPicoRow;
            perform action displayLocalMeasurement : DisplayLocalMeasurement;
        }

        part def RaspberryPiLogger {
            in port usbIn : ~PicoUSBPort;
            out port rawOut : RawRecordPort;
            out port processedOut : ProcessedRowPort;

            perform action retainRawInput : RetainRawInput;
            perform action createProcessedRow : CreateProcessedRow;
        }

        part def RawDataStorage {
            in port rawIn : ~RawRecordPort;
            out port rawOut : RawRecordPort;
        }

        part def ProcessedDataStorage {
            in port processedIn : ~ProcessedRowPort;
            out port processedOut : ProcessedRowPort;
        }

        part def BrowserDashboard {
            in port processedIn : ~ProcessedRowPort;
            perform action presentDashboard : PresentDashboard;
        }

        part def MacSynchronization {
            in port rawIn : ~RawRecordPort;
            in port processedIn : ~ProcessedRowPort;
            out port rawOut : SynchronizedRawPort;
            out port processedOut : SynchronizedProcessedPort;

            perform action synchronizeRawData : SynchronizeRawData;
            perform action synchronizeProcessedData : SynchronizeProcessedData;
        }

        part def MacLocalDataStore {
            in port rawIn : ~SynchronizedRawPort;
            in port processedIn : ~SynchronizedProcessedPort;
            out port processedOut : SynchronizedProcessedPort;
        }

        part def JupyterNotebook {
            in port localProcessedIn : ~SynchronizedProcessedPort;
            perform action analyzeLocalData : AnalyzeLocalData;
        }

        part def RaspberryPiHost {
            part logger : RaspberryPiLogger;
            part rawDataStorage : RawDataStorage;
            part processedDataStorage : ProcessedDataStorage;
            part dashboard : BrowserDashboard;

            interface rawStorage : RawRecordInterface connect
                source ::> logger.rawOut to target ::> rawDataStorage.rawIn;
            interface processedStorage : ProcessedRowInterface connect
                source ::> logger.processedOut to target ::> processedDataStorage.processedIn;
            interface dashboardData : ProcessedRowInterface connect
                source ::> processedDataStorage.processedOut
                to target ::> dashboard.processedIn;
        }

        part def MacHost {
            part synchronization : MacSynchronization;
            part localData : MacLocalDataStore;
            part jupyter : JupyterNotebook;

            interface localRawData : SynchronizedRawInterface connect
                source ::> synchronization.rawOut to target ::> localData.rawIn;
            interface localProcessedData : SynchronizedProcessedInterface connect
                source ::> synchronization.processedOut to target ::> localData.processedIn;
            interface analysisData : SynchronizedProcessedInterface connect
                source ::> localData.processedOut to target ::> jupyter.localProcessedIn;
        }

        part def DesignMonitoringSystem :> FunctionalMonitoringSystem {
            part pico : PicoAcquisition;
            part raspberryPi : RaspberryPiHost;
            part mac : MacHost;

            interface usbMeasurements : PicoUSBInterface connect
                source ::> pico.usbOut to target ::> raspberryPi.logger.usbIn;
            interface rawSynchronization : RawRecordInterface connect
                source ::> raspberryPi.rawDataStorage.rawOut
                to target ::> mac.synchronization.rawIn;
            interface processedSynchronization : ProcessedRowInterface connect
                source ::> raspberryPi.processedDataStorage.processedOut
                to target ::> mac.synchronization.processedIn;

            allocate receiveVEDirect to pico;
            allocate validateMeasurement to pico;
            allocate publishPicoRow to pico;
            allocate displayLocalMeasurement to pico;
            allocate retainRawInput to raspberryPi.logger;
            allocate createProcessedRow to raspberryPi.logger;
            allocate presentDashboard to raspberryPi.dashboard;
            allocate synchronizeRawData to mac.synchronization;
            allocate synchronizeProcessedData to mac.synchronization;
            allocate analyzeLocalData to mac.jupyter;
        }
    }

    // ---------------------------------------------------------------- 4 Product
    package Solar_Product {
        private import Solar_Design::*;
        private import Solar_Requirements::*;

        part def SmartSolarMPPT {
            doc /* External charge controller and source of VE.Direct monitoring data. */
            out port veDirectOut : VEDirectPort;
        }

        part def DeployedMonitoringSystem :> DesignMonitoringSystem;

        occurrence def SolarMonitoringProductContext {
            part mppt : SmartSolarMPPT;
            part monitoringSystem : DeployedMonitoringSystem;

            interface externalVEDirect : VEDirectInterface connect
                source ::> mppt.veDirectOut
                to target ::> monitoringSystem.pico.veDirectIn;

            satisfy requirement validPublication : ValidMeasurementPublication
                by monitoringSystem;
            satisfy requirement independentLogging : IndependentEdgeLogging
                by monitoringSystem;
            satisfy requirement readOnlyDashboard : ReadOnlyDashboard
                by monitoringSystem;
            satisfy requirement localAnalysis : LocalOnlyAnalysis
                by monitoringSystem;
        }
    }
}
