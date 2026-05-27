// Conversion du code p5.js vers Processing
// Animation mathématique avec effets de rotation et de sine
// https://x.com/yuruyurau/status/1973405239878492467
// Export GIF de 6 secondes

import gifAnimation.*;

GifMaker gifExport;
float t = 0;
int w = 400;
int frameRate = 30; // 30 fps
int totalFrames = 180; // 6 secondes * 30 fps = 180 frames
int currentFrame = 0;
boolean recording = true;

void setup() {
  size(400, 400);
  frameRate(frameRate);
  
  // Initialiser le GIF export
  gifExport = new GifMaker(this, "yuruyurau_animation.gif");
  gifExport.setRepeat(0); // Loop infini
  gifExport.setQuality(10); // Qualité (1-255, plus bas = meilleur)
  gifExport.setDelay(33); // Délai entre frames en ms (33ms ≈ 30fps)
}

void draw() {
  background(6, 96);
  stroke(255, 46);
  
  t += PI / 90;
  
  for (int i = 0; i < 40000; i++) {
    drawPoint(i % 200, floor(i / 200.0));
  }
  
  // Enregistrer les frames pour le GIF
  if (recording && currentFrame < totalFrames) {
    gifExport.addFrame();
    currentFrame++;
    println("Frame " + currentFrame + "/" + totalFrames + " capturée");
    
    if (currentFrame == totalFrames) {
      gifExport.finish();
      println("GIF terminé ! Sauvegardé dans le dossier du sketch.");
      recording = false;
    }
  }
}

void drawPoint(float x, float y) {
  float k = x / 8 - 12.5;
  float e = y / 8 - 12;
  float o = 2 - mag(k, e) / 3;
  float d = -5 * abs(sin(k / 2) * cos(e * 0.6));
  
  float px = (x + e * cos(t) + d * k * sin(d + t)) * 0.7 + k * o + 130;
  float py = (y - d * o * 9 + y * e / 19 + d * e * cos(d + t)) * 0.7 + e * o + 150;
  
  point(px, py);
}
