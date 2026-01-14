#include <SPI.h>
#include <MFRC522.h>

#define RST_PIN D2
#define SS_PIN  D8

MFRC522 rfid(SS_PIN, RST_PIN);  // Create instance

MFRC522::MIFARE_Key key;  // 🔑 Define key object

void setup() {
  Serial.begin(115200);
  SPI.begin();
  rfid.PCD_Init();
  delay(50);

  // Initialize the authentication key to 0xFF (default key for many cards)
  for (byte i = 0; i < 6; i++) key.keyByte[i] = 0xFF;

  Serial.println("🔄 RFID Reader Initialized");
  Serial.println("📡 Bring card close to the reader...");
}

void loop() {
  if (!rfid.PICC_IsNewCardPresent() || !rfid.PICC_ReadCardSerial()) {
    delay(200);
    return;
  }

  Serial.println("\n✅ Card Detected!");
  Serial.print("🆔 UID: ");
  for (byte i = 0; i < rfid.uid.size; i++) {
    Serial.print(rfid.uid.uidByte[i] < 0x10 ? "0" : "");
    Serial.print(rfid.uid.uidByte[i], HEX);
    Serial.print(" ");
  }
  Serial.println();

  byte block = 1;
  byte len = 18;
  byte buffer[18];
  MFRC522::StatusCode status;

  // 🔐 Authenticate with key
  status = rfid.PCD_Authenticate(MFRC522::PICC_CMD_MF_AUTH_KEY_A, block, &key, &(rfid.uid));
  if (status != MFRC522::STATUS_OK) {
    Serial.print("❌ Auth Failed: ");
    Serial.println(rfid.GetStatusCodeName(status));
  } else {
    status = rfid.MIFARE_Read(block, buffer, &len);
    if (status == MFRC522::STATUS_OK) {
      Serial.print("📄 Data in block ");
      Serial.print(block);
      Serial.print(": ");
      bool empty = true;
      for (int i = 0; i < 16; i++) {
        if (buffer[i] != 0x00) empty = false;
        Serial.write(isPrintable(buffer[i]) ? buffer[i] : '.');
      }
      if (empty) {
        Serial.println("\n⚠️ No data exists in this block.");
      } else {
        Serial.println("\n✅ Data read successfully.");
      }
    } else {
      Serial.print("❌ Read failed: ");
      Serial.println(rfid.GetStatusCodeName(status));
    }
  }

  rfid.PICC_HaltA();
  rfid.PCD_StopCrypto1();

  delay(2000);
}
