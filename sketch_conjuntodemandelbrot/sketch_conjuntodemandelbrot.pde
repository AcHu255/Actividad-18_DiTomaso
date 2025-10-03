float xmin = -2.5;
float xmax = 1;
float ymin = -1.5;
float ymax = 1.5;
int maxIterations = 100;
boolean explorerMode = false;
float zoomFactor = 0.5;
float offsetX = 0;
float offsetY = 0;

void setup() {
  size(800, 800);
  colorMode(HSB, 360, 100, 100);
  noStroke();
  frameRate(30);
}

void draw() {
  loadPixels();
  for (int x = 0; x < width; x++) {
    for (int y = 0; y < height; y++) {
      float a = map(x, 0, width, xmin + offsetX, xmax + offsetX);
      float b = map(y, 0, height, ymin + offsetY, ymax + offsetY);
      float ca = a;
      float cb = b;
      int n = 0;
      while (n < maxIterations) {
        float aa = a * a - b * b;
        float bb = 2 * a * b;
        a = aa + ca;
        b = bb + cb;
        if (abs(a + b) > 16) break;
        n++;
      }
      float hue = map(n, 0, maxIterations, 0, 360);
      float sat = 80;
      float bri = (n == maxIterations) ? 0 : 100;
      int pix = x + y * width;
      pixels[pix] = color(hue, sat, bri);
    }
  }
  updatePixels();

  if (explorerMode) {
    offsetX += random(-0.01, 0.01);
    offsetY += random(-0.01, 0.01);
    float zoom = random(0.95, 1.05);
    float centerX = (xmin + xmax) / 2 + offsetX;
    float centerY = (ymin + ymax) / 2 + offsetY;
    float w = (xmax - xmin) * zoom;
    float h = (ymax - ymin) * zoom;
    xmin = centerX - w / 2;
    xmax = centerX + w / 2;
    ymin = centerY - h / 2;
    ymax = centerY + h / 2;
  }
}

void mousePressed() {
  float mx = map(mouseX, 0, width, xmin + offsetX, xmax + offsetX);
  float my = map(mouseY, 0, height, ymin + offsetY, ymax + offsetY);
  float w = (xmax - xmin) * zoomFactor;
  float h = (ymax - ymin) * zoomFactor;
  xmin = mx - w / 2;
  xmax = mx + w / 2;
  ymin = my - h / 2;
  ymax = my + h / 2;
}

void keyPressed() {
  if (key == 'e') {
    explorerMode = !explorerMode;
  } else if (key == '+' && maxIterations < 1000) {
    maxIterations += 50;
  } else if (key == '-' && maxIterations > 50) {
    maxIterations -= 50;
  }
}
