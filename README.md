# Garage Door Simulation

A garage door control simulation developed with Processing, Arduino serial communication, and MIT App Inventor Bluetooth control logic. The project visualizes the opening and closing of a garage door and displays a blinking status indicator.

## Features

- Animated garage door opening and closing in a graphical interface.
- Green blinking indicator for opening and red blinking indicator for closing.
- Serial command reception at 9600 baud.
- Arduino firmware prototype that forwards valid Bluetooth commands to Processing.
- Documented mobile application logic for Bluetooth device selection, connection feedback, and door control commands.

## Technologies

- **Processing (Java mode):** graphical simulation and animation.
- **Processing Serial library:** serial communication.
- **MIT App Inventor:** Bluetooth control block logic.
- **Arduino (C/C++):** Bluetooth-to-USB serial command bridge prototype.

## Command protocol

| Command | Action | Indicator |
| --- | --- | --- |
| `A` | Open the garage door | Blinking green |
| `K` | Close the garage door | Blinking red |

The Processing sketch expects newline-terminated serial commands (for example, `A\n` or `K\n`). The documented mobile application sends `A` or `K` over Bluetooth. The Arduino firmware accepts only these two commands and forwards each over USB serial using `Serial.println()`, which supplies the expected newline delimiter.

## Repository structure

```text
GarageDoorSimulation/
    GarageDoorSimulation.pde
ArduinoGarageDoor/
    ArduinoGarageDoor.ino
AppInventor_Bluetooth_Logic.txt
README.md
```

## Running the simulation

1. Install [Processing](https://processing.org/download) and open it in Java mode.
2. Open `GarageDoorSimulation/GarageDoorSimulation.pde`.
3. Connect a compatible serial device to the computer before running the sketch.
4. The sketch uses the first available serial port (`Serial.list()[0]`). If necessary, check the printed port list and adjust the port index in `setup()`.
5. Run the sketch and send newline-terminated `A` or `K` commands at 9600 baud from the connected device.

## Arduino firmware prototype

The firmware was added after the original simulation, with AI assistance. It assumes an Arduino Uno and an HC-05 Bluetooth Classic serial module in data mode at 9600 baud. Other boards or modules may require changes.

- HC-05 TXD connects to Arduino D10 (software RX).
- Arduino D11 (software TX) connects to HC-05 RXD through appropriate voltage-level conversion.
- Use a common ground and a power supply suitable for the specific Bluetooth module or breakout board.
- Upload `ArduinoGarageDoor/ArduinoGarageDoor.ino` using the Arduino IDE, pair the phone with the Bluetooth module, and use the App Inventor controls. Close the Arduino Serial Monitor before opening the same USB port in Processing.

The firmware is a command bridge only; the door and indicators are simulated in Processing. No physical motor, door-position sensor, or safety controller is implemented.

## Project scope and limitations

This repository contains the Processing simulation source code and a textual description of the MIT App Inventor blocks. An Arduino firmware prototype is included, but the original hardware wiring diagram and App Inventor `.aia` project are not available. The text file cannot be imported directly into MIT App Inventor; it can be used as a reference to recreate the blocks.

The current simulation requires an available serial port. It has no keyboard-only demo mode. Its status indicators show the last received command rather than confirming a physical door position. The Arduino prototype has not been compiled against the actual Arduino board core or tested on hardware. Hardware integration and execution remain unverified.
