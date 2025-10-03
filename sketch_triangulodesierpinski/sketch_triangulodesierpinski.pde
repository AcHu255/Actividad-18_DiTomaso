int depth = 5; // Profundidad inicial
float triangleHeight;
PVector p1, p2, p3;
float angle = 0; // Ángulo de rotación

void setup() {
  size(800, 800);
  triangleHeight = sqrt(3) / 2 * width;
  p1 = new PVector(width / 2, 0);
  p2 = new PVector(0, triangleHeight);
  p3 = new PVector(width, triangleHeight);
  frameRate(30);
  colorMode(HSB, 360, 100, 100); // Colores HSB para dinamismo
}

void draw() {
  background(0);
  translate(width / 2, height / 2);
  rotate(angle);
  translate(-width / 2, -height / 2);
  drawTriangle(depth, p1, p2, p3, depth);
  angle += 0.01;
}

void drawTriangle(int d, PVector p1, PVector p2, PVector p3, int originalDepth) {
  if (d == 0) {
    float hue = map(originalDepth, 0, 10, 0, 360); // Color según profundidad
    float sat = map(d, 0, originalDepth, 100, 50);
    float bri = map(d, 0, originalDepth, 100, 80);
    fill(hue, sat, bri);
    noStroke();
    triangle(p1.x, p1.y, p2.x, p2.y, p3.x, p3.y);
  } else {
    PVector mid1 = PVector.lerp(p1, p2, 0.5);
    PVector mid2 = PVector.lerp(p2, p3, 0.5);
    PVector mid3 = PVector.lerp(p1, p3, 0.5);
    drawTriangle(d - 1, p1, mid1, mid3, originalDepth);
    drawTriangle(d - 1, mid1, p2, mid2, originalDepth);
    drawTriangle(d - 1, mid3, mid2, p3, originalDepth);
  }
}

void keyPressed() {
  if (keyCode == UP && depth < 10) {
    depth++;
  } else if (keyCode == DOWN && depth > 0) {
    depth--;
  }
}
