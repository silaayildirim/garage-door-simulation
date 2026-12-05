#include <SoftwareSerial.h>

// Arduino Uno + HC-05 Bluetooth module (assumed hardware).
// SoftwareSerial pins: RX = 10, TX = 11.
SoftwareSerial bluetooth(10, 11);

const long baudRate = 9600;

void setup() {
  Serial.begin(baudRate);     // USB connection to Processing
  bluetooth.begin(baudRate); // Bluetooth connection to the mobile app
}

void loop() {
  while (bluetooth.available() > 0) {
    char command = bluetooth.read();

    // A: open the simulated door, K: close the simulated door.
    if (command == 'A' || command == 'K') {
      // Processing reads commands until a newline character.
      Serial.println(command);
    }
  }
}
