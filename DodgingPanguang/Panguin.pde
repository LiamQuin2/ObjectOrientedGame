class Panguin {
  PImage panguin;
  PVector pos;

  Panguin(float temppanX, float temppanY) {
    pos = new PVector(temppanX, temppanY);
    panguin = loadImage("PanguinImage.png");
  }

  void display() {
    image(panguin, pos.x, pos.y, 125, 125);

    if (moveL == true) {
      pos.x = pos.x - 2;
    }
    if (moveR == true) {
      pos.x = pos.x + 2;
    }

    if (pos.x < -20) {
      pos.x = 420;
    }
    if (pos.x > 420) {
      pos.x = -20;
    }
  }
}
