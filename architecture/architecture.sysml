package SolarMonitoringArchitecture {

    item def VEDirectFrame;
    item def ValidatedMeasurement;
    item def RawMeasurementData;
    item def ProcessedMeasurementData;
    item def SynchronizedMeasurementData;

    part def SmartSolarMPPT;
    part def PicoAcquisition;
    part def RaspberryPiLogger;
    part def RawDataStorage;
    part def ProcessedDataStorage;
    part def BrowserDashboard;
    part def MacSynchronization;
    part def JupyterNotebook;

    part def SolarMonitoringSystem {
        part mppt : SmartSolarMPPT;
        part pico : PicoAcquisition;
        part logger : RaspberryPiLogger;
        part rawDataStorage : RawDataStorage;
        part processedDataStorage : ProcessedDataStorage;
        part dashboard : BrowserDashboard;
        part macSynchronization : MacSynchronization;
        part jupyterAnalysis : JupyterNotebook;

        connection veDirectData : VEDirectConnection connect mppt to pico;
        connection usbMeasurements : USBSerialConnection connect pico to logger;
        connection rawMeasurements : RawStorageConnection connect logger to rawDataStorage;
        connection processedMeasurements : ProcessedStorageConnection connect logger to processedDataStorage;
        connection dashboardData : DashboardDataConnection connect processedDataStorage to dashboard;
        connection synchronizedData : SynchronizationConnection connect processedDataStorage to macSynchronization;
        connection analysisData : LocalAnalysisConnection connect macSynchronization to jupyterAnalysis;
    }

    connection def VEDirectConnection {
        end mppt : SmartSolarMPPT;
        end pico : PicoAcquisition;
        item payload : VEDirectFrame;
    }

    connection def USBSerialConnection {
        end pico : PicoAcquisition;
        end logger : RaspberryPiLogger;
        item measurement : ValidatedMeasurement;
    }

    connection def RawStorageConnection {
        end logger : RaspberryPiLogger;
        end rawDataStorage : RawDataStorage;
        item data : RawMeasurementData;
    }

    connection def ProcessedStorageConnection {
        end logger : RaspberryPiLogger;
        end processedDataStorage : ProcessedDataStorage;
        item data : ProcessedMeasurementData;
    }

    connection def DashboardDataConnection {
        end processedDataStorage : ProcessedDataStorage;
        end dashboard : BrowserDashboard;
        item data : ProcessedMeasurementData;
    }

    connection def SynchronizationConnection {
        end processedDataStorage : ProcessedDataStorage;
        end macSynchronization : MacSynchronization;
        item data : SynchronizedMeasurementData;
    }

    connection def LocalAnalysisConnection {
        end macSynchronization : MacSynchronization;
        end jupyterAnalysis : JupyterNotebook;
        item data : SynchronizedMeasurementData;
    }

    part solarMonitoringSystem : SolarMonitoringSystem;
}
