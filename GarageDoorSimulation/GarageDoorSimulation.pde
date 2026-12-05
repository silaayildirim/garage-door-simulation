// Garaj Kapısı Simülasyonu (Processing)
//
// Arduino'dan gelen "A" komutu: kapı açılır, yeşil ışık yanar
// Arduino'dan gelen "K" komutu: kapı kapanır, kırmızı ışık yanar

import processing.serial.*;

Serial port;
String gelen = "";
String durum = "";
float kapakY = 150; // Kapının başlangıç yüksekliği
boolean kapiAciliyor = false;
boolean kapiKapanıyor = false;

void setup() {
  size(400, 300);
  println(Serial.list()); // Bağlı seri portları listeler
  port = new Serial(this, Serial.list()[0], 9600); // İlk seri porta bağlanır
}

void draw() {
  background(255);

  // Başlık
  fill(0);
  textSize(20);
  text("Garaj Kapısı Simülasyonu", 90, 30);

  // Kapak (dikdörtgen) çizimi
  fill(150);
  rect(150, kapakY, 100, 100);

  // Kapak hareketi
  if (kapiAciliyor && kapakY > 50) {
    kapakY -= 1.5;
  } else if (kapiKapanıyor && kapakY < 150) {
    kapakY += 1.5;
  }

  // Işık göstergesi
  if (durum.equals("A")) {
    if (frameCount % 30 < 15) fill(0, 255, 0); // Yeşil yanar
    else fill(255);
    ellipse(50, 250, 30, 30);
    fill(0);
    text("KAPI AÇILIYOR", 90, 255);
  } else if (durum.equals("K")) {
    if (frameCount % 30 < 15) fill(255, 0, 0); // Kırmızı yanar
    else fill(255);
    ellipse(50, 250, 30, 30);
    fill(0);
    text("KAPI KAPANIYOR", 90, 255);
  } else {
    fill(100);
    ellipse(50, 250, 30, 30);
    fill(0);
    text("BEKLENİYOR...", 90, 255);
  }
}

void serialEvent(Serial port) {
  gelen = port.readStringUntil('\n');
  if (gelen != null) {
    gelen = trim(gelen);
    println("Gelen: " + gelen);
    if (gelen.equals("A")) {
      durum = "A";
      kapiAciliyor = true;
      kapiKapanıyor = false;
    } else if (gelen.equals("K")) {
      durum = "K";
      kapiAciliyor = false;
      kapiKapanıyor = true;
    }
  }
}