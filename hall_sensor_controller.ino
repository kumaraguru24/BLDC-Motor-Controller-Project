// Hall Sensor Detection for BLDC Motor
// Corrected Arduino Code

const int hallA = 2;
const int hallB = 3;
const int hallC = 4;

int sensorA = 0;
int sensorB = 0;
int sensorC = 0;

void setup() {

  // Initialize Hall sensor pins as input
  pinMode(hallA, INPUT);
  pinMode(hallB, INPUT);
  pinMode(hallC, INPUT);

  // Start serial communication
  Serial.begin(9600);

  Serial.println("BLDC Hall Sensor Detection Started");
}

void loop() {

  // Read Hall sensor values
  sensorA = digitalRead(hallA);
  sensorB = digitalRead(hallB);
  sensorC = digitalRead(hallC);

  // Print sensor values to Serial Monitor
  Serial.print("Hall A: ");
  Serial.print(sensorA);

  Serial.print(" | Hall B: ");
  Serial.print(sensorB);

  Serial.print(" | Hall C: ");
  Serial.println(sensorC);

  // Small delay for stable reading
  delay(200);
}
