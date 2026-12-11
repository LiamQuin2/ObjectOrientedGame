class Panguin {
  PImage panguin;
  PVector pos;

  Panguin(float temppanX, float temppanY) {
    pos = new PVector(temppanX, temppanY); // Set the starting X and Y coordinates
    panguin = loadImage("PanguinImage.png");
  }

  void display() {
    image(panguin, pos.x, pos.y, 125, 125); // Display the image to this position

    if (moveL == true) { // If move left is true, -2 from the X position to move left
      pos.x = pos.x - 2;
    }
    if (moveR == true) { // If move Right is true, add 2 to the X position to move Right
      pos.x = pos.x + 2;
    }

    if (pos.x < -20) { // If the penguin is moved off the screen to the left, move to the opposite side
      pos.x = 420;
    }
    if (pos.x > 420) { // If the penguin is moved off the screen to the right, move to the opposite side
      pos.x = -20;
    }
  }
}
