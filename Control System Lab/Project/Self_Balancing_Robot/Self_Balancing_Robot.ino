#include <Wire.h>

// MPU6050 I2C address
#define MPU6050_ADDR 0x68

// MPU6050 registers
#define GYRO_XOUT_H  0x43
#define PWR_MGMT_1   0x6B

// Motor driver pins
#define ENA 9    // PWM pin for motor A
#define IN1 4    // Direction pin for motor A
#define IN2 5    // Direction pin for motor A
#define ENB 10    // PWM pin for motor B
#define IN3 6    // Direction pin for motor B
#define IN4 7    // Direction pin for motor B

// Target angle
#define TARGET_ANGLE 180

void setup() {
    // Initialize I2C communication
    Wire.begin();
    Serial.begin(9600);

    // Wake up the MPU6050 (it starts in sleep mode)
    Wire.beginTransmission(MPU6050_ADDR);
    Wire.write(PWR_MGMT_1);
    Wire.write(0); // Set to 0 to wake up the sensor
    Wire.endTransmission();

    // Initialize motor driver pins
    pinMode(ENA, OUTPUT);
    pinMode(IN1, OUTPUT);
    pinMode(IN2, OUTPUT);
    pinMode(ENB, OUTPUT);
    pinMode(IN3, OUTPUT);
    pinMode(IN4, OUTPUT);

    Serial.println("System Initialized");
}

void loop() {
    int16_t gyroZ = readMPU6050(GYRO_XOUT_H + 4);

    // Map the gyro reading to an angle (example calibration)
    int angle = map(gyroZ, -32768, 32767, 0, 360);

    Serial.print("Gyro Angle: ");
    Serial.println(angle);

    if (angle == TARGET_ANGLE) {
        // Stop motors
        stopMotors();
        Serial.println("Motors Stopped");
    } else if (angle < TARGET_ANGLE) {
        // Move motors backward
        moveMotorsBackward();
        Serial.println("Motors Moving Backward");
    } else {
        // Move motors forward
        moveMotorsForward();
        Serial.println("Motors Moving Forward");
    }

    // Delay for readability
    delay(100);
}

// Function to stop both motors
void stopMotors() {
    digitalWrite(IN1, LOW);
    digitalWrite(IN2, LOW);
    digitalWrite(IN3, LOW);
    digitalWrite(IN4, LOW);
    analogWrite(ENA, 0);
    analogWrite(ENB, 0);
}

// Function to move both motors forward
void moveMotorsForward() {
    digitalWrite(IN1, HIGH);
    digitalWrite(IN2, LOW);
    digitalWrite(IN3, HIGH);
    digitalWrite(IN4, LOW);
    analogWrite(ENA, 150); // Set speed (adjust as needed)
    analogWrite(ENB, 150); // Set speed (adjust as needed)
}

// Function to move both motors backward
void moveMotorsBackward() {
    digitalWrite(IN1, LOW);
    digitalWrite(IN2, HIGH);
    digitalWrite(IN3, LOW);
    digitalWrite(IN4, HIGH);
    analogWrite(ENA, 150); // Set speed (adjust as needed)
    analogWrite(ENB, 150); // Set speed (adjust as needed)
}

// Function to read 16-bit values from MPU6050
int16_t readMPU6050(uint8_t registerAddr) {
    Wire.beginTransmission(MPU6050_ADDR);
    Wire.write(registerAddr);
    Wire.endTransmission(false);

    Wire.requestFrom(MPU6050_ADDR, 2);
    int16_t value = Wire.read() << 8 | Wire.read();
    return value;
}