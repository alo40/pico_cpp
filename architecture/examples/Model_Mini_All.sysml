package Scratchpad {
    doc
    /* A minimal, self-contained walk through the training's steps, using a tiny delivery robot:
     *   0 General      - project metadata and a metamodel (mass roll-up)
     *   1 Requirements - requirements with an ID, statement, rationale and a checkable constraint
     *   2 Functional   - functions (actions) exchanging items, and operating modes (states)
     *   3 Design       - logical parts with ports, connected by an interface
     *   4 Product      - a concrete product built from components, and what it satisfies
     */

    // ---------------------------------------------------------------- 0 General
    package Scratch_General {
        private import ISQ::MassValue;
        private import NumericalFunctions::sum;

        metadata def RequirementGroup {
            doc /* A requirement def that only groups other requirements. */
        }

        // Mass: every part sets its own mass; totalMass adds the parts it is made of.
        abstract part def PhysicalComponent {
            abstract part massConstituent : PhysicalComponent [*];
            attribute mass : MassValue;
            attribute totalMass : MassValue = mass + sum(massConstituent.totalMass);
        }
    }

    // ---------------------------------------------------------------- 1 Requirements
    package Scratch_Requirements {
        private import ISQ::*;
        private import SI::*;
        private import Scratch_General::*;

        part def Robot :> PhysicalComponent {
            doc /* The subject of the requirements: what is asked of any robot. */
            attribute maxSpeed : SpeedValue;
        }

        requirement def <'REQ'> RobotRequirements {
            @RequirementGroup;
            requirement light : Light;
            requirement limitedSpeed : LimitedSpeed;
        }

        requirement def <'REQ-001'> Light {
            doc statement /* The robot shall weigh at most 2 kg. */
            doc rationale /* One person must be able to carry it. */
            subject robot : Robot;
            attribute limit : MassValue = 2 [kg];
            require constraint { robot.totalMass <= limit }
        }

        requirement def <'REQ-002'> LimitedSpeed {
            doc statement /* The robot shall drive no faster than 0.5 m/s. */
            doc rationale /* It shares corridors with people. */
            subject robot : Robot;
            attribute limit : SpeedValue = 0.5 ['m/s'];
            require constraint { robot.maxSpeed <= limit }
        }
    }

    // ---------------------------------------------------------------- 2 Functional
    package Scratch_Functional {
        // What is exchanged, and what the robot does: no parts, no technology.
        item def MotionCommand;

        action def PlanMotion {
            out item command : MotionCommand;
        }
        action def GenerateMotion {
            in item command : MotionCommand;
        }

        action def Drive {
            action plan : PlanMotion;
            action generate : GenerateMotion;
            flow plan.command to generate.command;
        }

        // Operating modes as a state machine.
        attribute def StartSignal;
        attribute def StopSignal;

        state def OperatingModes {
            entry; then off;

            state off;
            state driving;

            transition off_to_driving first off accept StartSignal then driving;
            transition driving_to_off first driving accept StopSignal then off;
        }
    }

    // ---------------------------------------------------------------- 3 Design
    package Scratch_Design {
        private import Scratch_General::PhysicalComponent;
        private import Scratch_Functional::*;
        private import Scratch_Requirements::Robot;

        // A port carrying the functional item, and an interface between two such ports.
        port def CommandPort {
            out item command : MotionCommand;
        }
        interface def CommandInterface {
            end source : CommandPort;
            end target : ~CommandPort;
        }

        // Logical parts: which function each one performs, and through which port.
        part def Computer :> PhysicalComponent {
            port commandOut : CommandPort;
            perform action plan : PlanMotion;
        }
        part def Motor :> PhysicalComponent {
            port commandIn : ~CommandPort;
            perform action generate : GenerateMotion;
        }

        // The logical robot: it is a Robot, its parts are wired, and it has the modes.
        part def DesignRobot :> Robot {
            part computer : Computer :> massConstituent;
            part motor : Motor :> massConstituent;
            interface : CommandInterface connect
                source ::> computer.commandOut to target ::> motor.commandIn;
            exhibit state modes : OperatingModes;
        }
    }

    // ---------------------------------------------------------------- 4 Product
    package Scratch_Product {
        private import SI::*;
        private import Scratch_Design::*;
        private import Scratch_Requirements::*;

        // Bought components with real values.
        part def PiBoard :> Computer {
            attribute :>> mass = 50 [g];
        }
        part def SmallMotor :> Motor {
            attribute :>> mass = 300 [g];
        }

        // The product: picks components and sets its own values.
        part def MiniBot :> DesignRobot {
            attribute :>> mass = 400 [g];   // the frame itself
            attribute :>> maxSpeed = 0.3 ['m/s'];
            part :>> computer : PiBoard;
            part :>> motor : SmallMotor;
        }

        // The product context: which requirements this product satisfies.
        occurrence def MiniBotContext {
            part platform : MiniBot;
            satisfy requirement light : Light by platform;
            satisfy requirement limitedSpeed : LimitedSpeed by platform;
        }
    }
}
