Table dataTable;
String[] categories = {"Pharma", "Tech", "Education", "Transport", "Film", "Game", "Stageplay"};
color[] lineColors = new color[7];
int[] curves = {300, 450, 200, 380, 520, 260, 420};
float pixelsPerAd = 6;

int hoveredLine = -1;
int hoveredAds = 0;
String hoveredDate = "";

void setup() {
  size(1200, 800);
  strokeCap(ROUND);
  dataTable = loadTable("datatable.csv", "header");

  lineColors[0] = color(220, 36, 31);
  lineColors[1] = color(0, 25, 168);
  lineColors[2] = color(0, 125, 50);
  lineColors[3] = color(255, 206, 0);
  lineColors[4] = color(155, 0, 88);
  lineColors[5] = color(134, 143, 152);
  lineColors[6] = color(105, 80, 161);
}

void draw() {
  background(245, 240, 230);
  fill(30);
  textSize(22);
  text("Ads I saw on my commute", 20, 35);
  textSize(12);
  text("Oct 15 to Nov 30, 2026", 20, 55);

  hoveredLine = -1;

  for (int lineNum = 0; lineNum < 7; lineNum++) {

    float distance = 0;
    for (int row = 0; row < dataTable.getRowCount(); row++) {
      int ads = round(dataTable.getFloat(row, categories[lineNum]));
      if (ads > 0) {
        distance = distance + ads * pixelsPerAd;
      }
    }

    stroke(lineColors[lineNum]);
    strokeWeight(8);
    for (float d = 0; d < distance; d = d + 2) {
      line(getX(lineNum, d), getY(lineNum, d), getX(lineNum, d + 2), getY(lineNum, d + 2));
    }

    fill(255);
    ellipse(getX(lineNum, 0), getY(lineNum, 0), 16, 16);

    stroke(20);
    strokeWeight(3);
    distance = 0;
    for (int row = 0; row < dataTable.getRowCount(); row++) {
      int ads = round(dataTable.getFloat(row, categories[lineNum]));
      if (ads > 0) {
        distance = distance + ads * pixelsPerAd;
        float x = getX(lineNum, distance);
        float y = getY(lineNum, distance);
        if (dist(mouseX, mouseY, x, y) < 8) {
          hoveredLine = lineNum;
          hoveredAds = ads;
          String[] dateParts = split(dataTable.getString(row, "Date"), "-");
          hoveredDate = dateParts[2] + "-" + dateParts[1] + "-" + dateParts[0];
          fill(lineColors[lineNum]);
          ellipse(x, y, 16, 16);
        } else {
          fill(255);
          ellipse(x, y, 11, 11);
        }
      }
    }
  }

  stroke(30);
  strokeWeight(1);
  fill(255);
  rect(15, height - 170, 170, 170);
  textSize(13);
  noStroke();

  fill(lineColors[0]);
  rect(25, height - 155, 30, 8);
  fill(30);
  text("Pharma Ad", 65, height - 147);

  fill(lineColors[1]);
  rect(25, height - 133, 30, 8);
  fill(30);
  text("Tech Ad", 65, height - 125);

  fill(lineColors[2]);
  rect(25, height - 111, 30, 8);
  fill(30);
  text("Education Ad", 65, height - 103);

  fill(lineColors[3]);
  rect(25, height - 89, 30, 8);
  fill(30);
  text("Transport Ad", 65, height - 81);

  fill(lineColors[4]);
  rect(25, height - 67, 30, 8);
  fill(30);
  text("Film Ad", 65, height - 59);

  fill(lineColors[5]);
  rect(25, height - 45, 30, 8);
  fill(30);
  text("Game Ad", 65, height - 37);

  fill(lineColors[6]);
  rect(25, height - 23, 30, 8);
  fill(30);
  text("Stageplay Ad", 65, height - 15);

  if (hoveredLine != -1) {
    stroke(30);
    strokeWeight(1);
    fill(255, 255, 220);
    rect(mouseX + 15, mouseY + 15, 170, 62);
    noStroke();
    fill(lineColors[hoveredLine]);
    rect(mouseX + 15, mouseY + 15, 6, 62);
    fill(30);
    textSize(13);
    text("Date: " + hoveredDate, mouseX + 29, mouseY + 33);
    text("Category: " + categories[hoveredLine], mouseX + 29, mouseY + 51);
    text("Ads seen: " + hoveredAds, mouseX + 29, mouseY + 69);
  }
}

float getX(int lineNum, float distance) {
  float curve = curves[lineNum];
  if (distance < curve) {
    return 170 + distance;
  } else if (distance < curve + 28.28) {
    return 170 + curve + (distance - curve) * 0.707;
  } else {
    return 170 + curve + 20 + (distance - curve - 28.28);
  }
}

float getY(int lineNum, float distance) {
  float y = 90 + lineNum * 85;
  float curve = curves[lineNum];
  if (distance < curve) {
    return y;
  } else if (distance < curve + 28.28) {
    return y + (distance - curve) * 0.707;
  } else {
    return y + 20;
  }
}
