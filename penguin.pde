/**
 * Penguin Drawing with Basic Shapes
 * Updated: uses settings() instead of size()
 */

boolean showGrid = true;
int U = 20;   // 1 unit = 20 pixels
int cols = 30, rows = 28;
int W = cols * U, H = rows * U;

void settings() {
  size(W, H);   // move size() here instead of setup()
}

void setup() {
  noLoop();     // no animation needed
  drawScene();
}

void draw() { }

void keyPressed() {
  if (key == 'g' || key == 'G') {
    showGrid = !showGrid;
    drawScene();
  }
  if (key == 's' || key == 'S') {
    saveFrame("penguin-####.png");
    println("Screenshot saved.");
  }
}

void drawScene() {
  background(220);

  if (showGrid) drawGrid();

  // --- BODY ---
  noStroke();
  fill(30);
  ellipse(W/2, H/2 + 4*U, 10*U, 14*U);

  // Belly
  fill(245);
  ellipse(W/2, H/2 + 4*U, 6*U, 10*U);

  // --- WINGS ---
  fill(30);
  ellipse(W/2 - 6*U, H/2 + 4*U, 3*U, 8*U);
  ellipse(W/2 + 6*U, H/2 + 4*U, 3*U, 8*U);

  // --- FEET ---
  fill(255, 165, 0);
  ellipse(W/2 - 2*U, H/2 + 11*U, 3*U, 1.5*U);
  ellipse(W/2 + 2*U, H/2 + 11*U, 3*U, 1.5*U);

  // --- HEAD ---
  fill(30);
  ellipse(W/2, H/2 - 2*U, 7*U, 7*U);

  // Face patch
  fill(245);
  ellipse(W/2, H/2 - 1.8*U, 4.5*U, 4.5*U);

  // Eyes
  fill(255);
  ellipse(W/2 - 1.2*U, H/2 - 2.3*U, 1.5*U, 1.5*U);
  ellipse(W/2 + 1.2*U, H/2 - 2.3*U, 1.5*U, 1.5*U);

  fill(0);
  ellipse(W/2 - 1.2*U, H/2 - 2.3*U, 0.6*U, 0.6*U);
  ellipse(W/2 + 1.2*U, H/2 - 2.3*U, 0.6*U, 0.6*U);

  // Beak
  fill(255, 140, 0);
  triangle(W/2 - 0.8*U, H/2 - 1.0*U,
           W/2 + 0.8*U, H/2 - 1.0*U,
           W/2, H/2 + 0.2*U);

  // Border
  noFill();
  stroke(80, 80, 90, 160);
  strokeWeight(2);
  rect(1, 1, W-2, H-2);
}

void drawGrid() {
  noStroke();
  fill(248);
  rect(0, 0, W, H);

  stroke(210);
  strokeWeight(1);
  for (int x = 0; x <= cols; x++) {
    line(x*U, 0, x*U, H);
  }
  for (int y = 0; y <= rows; y++) {
    line(0, y*U, W, y*U);
  }

  stroke(170);
  strokeWeight(2);
  for (int x = 0; x <= cols; x += 5) {
    line(x*U, 0, x*U, H);
  }
  for (int y = 0; y <= rows; y += 5) {
    line(0, y*U, W, y*U);
  }

  fill(90);
  textSize(12);
  text("Toggle grid: 'g' | Save: 's'", 10, 18);
}
