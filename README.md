# Garage Door Simulation

A garage door control simulation developed with Processing, serial communication, and MIT App Inventor Bluetooth control logic. The project visualizes the opening and closing of a garage door and displays a blinking status indicator.

## Features

- Animated garage door opening and closing in a graphical interface.
- Green blinking indicator for opening and red blinking indicator for closing.
- Serial command reception at 9600 baud.
- Documented mobile application logic for Bluetooth device selection, connection feedback, and door control commands.

## Technologies

- **Processing (Java mode):** graphical simulation and animation.
- **Processing Serial library:** serial communication.
- **MIT App Inventor:** Bluetooth control block logic.
- **Arduino:** intended serial command source for the simulation.

## Command protocol

| Command | Action | Indicator |
| --- | --- | --- |
| `A` | Open the garage door | Blinking green |
| `K` | Close the garage door | Blinking red |

The Processing sketch expects newline-terminated serial commands (for example, `A\n` or `K\n`). The documented mobile application sends `A` or `K` over Bluetooth. The Arduino firmware or an equivalent serial bridge must provide the expected newline delimiter to Processing.

## Repository structure

```text
GarageDoorSimulation/
    GarageDoorSimulation.pde
AppInventor_Bluetooth_Logic.txt
README.md
```

## Running the simulation

1. Install [Processing](https://processing.org/download) and open it in Java mode.
2. Open `GarageDoorSimulation/GarageDoorSimulation.pde`.
3. Connect a compatible serial device to the computer before running the sketch.
4. The sketch uses the first available serial port (`Serial.list()[0]`). If necessary, check the printed port list and adjust the port index in `setup()`.
5. Run the sketch and send newline-terminated `A` or `K` commands at 9600 baud from the connected device.

## Project scope and limitations

This repository contains the Processing simulation source code and a textual description of the MIT App Inventor blocks. The Arduino firmware, wiring diagram, and the original App Inventor `.aia` project are not included. The text file cannot be imported directly into MIT App Inventor; it can be used as a reference to recreate the blocks.

The current simulation requires an available serial port. It has no keyboard-only demo mode. Its status indicators show the last received command rather than confirming a physical door position. Hardware integration and execution have not been independently verified for this repository preparation.
