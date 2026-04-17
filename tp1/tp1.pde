
void setup(){
  size(800, 400);
  background(230, 100, 60);
  

  draw1();
  draw2();
}
void draw(){
 
}

// Burbujas
void draw1() {
  noStroke();
  fill(100, 150, 255, 140);

  int cols = 6;
  int rows = 4;

  float spacingX = width / (cols + 1);
  float spacingY = height / (rows + 1);

  for (int i = 1; i <= cols; i++) {
    for (int j = 1; j <= rows; j++) {
      float x = i * spacingX + random(-15, 15);
      float y = j * spacingY + random(-15, 15);
      float s = random(20, 35);

      ellipse(x, y, s, s);

      fill(180, 200, 255, 120);
      ellipse(x - s*0.2, y - s*0.2, s*0.3, s*0.3);
      fill(100, 150, 255, 140);
    }
  }
}

void draw2() {
  pushMatrix();
  translate(400, 250);

  noStroke();

  // Rostro
  fill(100, 120, 130);
  beginShape();
  vertex(-50, -120);
  vertex(30, -140);
  vertex(90, -80);
  vertex(85, 10);
  vertex(50, 120);
  vertex(-10, 140);
  vertex(-70, 90);
  vertex(-80, 10);
  endShape(CLOSE);

  // Sombra
  fill(20, 30, 50);
  beginShape();
  vertex(10, -110);
  vertex(90, -80);
  vertex(85, 10);
  vertex(50, 120);
  vertex(15, 70);
  vertex(20, -20);
  endShape(CLOSE);

  // Luz
  fill(185, 205, 210);
  beginShape();
  vertex(-50, -120);
  vertex(-5, -130);
  vertex(10, -40);
  vertex(-30, 30);
  vertex(-70, 10);
  endShape(CLOSE);

  // Cabello
  fill(15, 15, 25);
  beginShape();
  vertex(-50, -120);
  vertex(30, -140);
  vertex(90, -80);
  vertex(50, -60);
  vertex(10, -50);
  vertex(-20, -70);
  endShape(CLOSE);
  
  // ojos 
  fill(0);
  ellipse(-15, -30, 6, 6);
  ellipse(15, -35, 6, 6);

  // nariz 
  stroke(0);
  strokeWeight(2);
  line(5, -20, 15, 20);

  // boca 
  line(0, 50, 25, 55);
  noStroke();

  //  Cuello
  fill(30, 40, 60);
  rect(-20, 120, 40, 80);
 
  fill(220);
  beginShape();
  vertex(-70, 200);
  vertex(70, 200);
  vertex(25, 120);
  vertex(-25, 120);
  endShape(CLOSE);

  popMatrix();
}
