import processing.video.*;
import gab.opencv.*;
import java.awt.*;

Capture video;
OpenCV opencv;

void setup() {
  size(640, 480);
  
  // 初始化攝影機
  video = new Capture(this, 640, 480);
  video.start();
  
  // 初始化 OpenCV
  opencv = new OpenCV(this, 640, 480);
  opencv.loadCascade(OpenCV.CASCADE_FRONTALFACE);
}
void draw() {
  if (video.available()) {
    video.read();
    opencv.loadImage(video);
    Rectangle[] faces = opencv.detect();
    
    // 左右翻轉畫布
    pushMatrix();
    scale(-1, 1);           // 水平翻轉
    image(video, -width, 0); // 注意 x 位置要 -width
    popMatrix();
    
    // 畫臉框，也要翻轉 x 座標
    noFill();
    stroke(255, 0, 0);
    strokeWeight(2);
    for (Rectangle face : faces) {
      // 翻轉臉框位置
      rect(width - face.x - face.width, face.y, face.width, face.height);
    }
  }
}
