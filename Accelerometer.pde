import processing.serial.*;
import java.awt.event.KeyEvent;
import java.io.IOException;

Serial port;

String data = "";
float roll, pitch, temperature, pressure, altitude, realAltitude, seaLevelPressure, lat,  lon;
int azimuth, bearing;
String direction;

void setup() {
  size (960, 640, P3D);
  frameRate(60);
  port = new Serial(this, "/dev/cu.usbmodem1442201", 115200);
  port.bufferUntil('\n');
}

void draw() {
  translate(width / 2, height / 2, 0);
  background(33);
  textSize(22);
  text("Accelerometer roll: " + roll + ", pitch: " + pitch
    + "\nCompass azimuth: " + azimuth + "°, latitude: " + lat + ", longitude: " + lon
    + "\nEnvironment temperature: " + temperature + " °C, pressure: " + pressure + " hPa, altitude: " + altitude + " m", -460, 240);

  // rotate the object
  rotateX(radians(roll));
  rotateZ(radians(-pitch));

  // 3D object
  textSize(30);
  fill(255, 255, 255);
  box (386, 40, 200); // draw box
  textSize(25);
  fill(101, 198, 199);
  text("TBG", -183, 10, 101);
}

void serialEvent (Serial port) {
  try {
    data = port.readStringUntil('\n');
    if (data != null) {
      data = trim(data);
      println(data);
      String items[] = split(data, '/');
      if (items.length > 1) {
        roll = float(items[0]); // roll, pitch in degrees
        pitch = float(items[1]);
        azimuth = int(items[3]); // compass data
        lat = float(items[4]);
        lon = float(items[5]);
        temperature = float(items[6]); // environment data
        pressure = float(items[7]);
        altitude = float(items[8]);
        realAltitude = float(items[9]);
        seaLevelPressure = float(items[10]);
      }
    }
  } catch(Exception e) {
  }
}
