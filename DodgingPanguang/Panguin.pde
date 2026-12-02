class Panguin {
  PImage panguin;
  float panX = 0;

  Panguin() {
    panguin = loadImage("PanguinImage.png");
  }

  void display() {
    image(panguin, panX + 200, 300, 125, 125);
  }

  void keyPressed() {
    if (key == 'a' || keyCode == LEFT) {
      panX = panX - 2;
    }
    if (key == 'd' || keyCode == RIGHT) {
      panX = panX + 2;
    }
  }
}
