class Stop {
  int lineNum;
  int ads;
  String date;
  float x;
  float y;

  Stop(int stopLineNum, int stopAds, String stopDate, float distance) {
    lineNum = stopLineNum;
    ads = stopAds;
    String[] dateParts = split(stopDate, "-");
    date = dateParts[0] + "-" + dateParts[1] + "-" + dateParts[2];
    x = getX(lineNum, distance);
    y = getY(lineNum, distance);
  }

  boolean isHovered() {
    return dist(mouseX, mouseY, x, y) < 8;
  }

  void display() {
    stroke(20);
    strokeWeight(3);
    if (isHovered()) {
      fill(lineColors[lineNum]);
      ellipse(x, y, 16, 16);
    } else {
      fill(255);
      ellipse(x, y, 11, 11);
    }
  }
}
