class Atmosphere {
  PImage ceiling;
  PImage floor;

  Atmosphere() {
    ceiling = loadImage("CaveCeiling.png");
    floor = loadImage("CaveFloor.png");
  }

  void display() {
    image(ceiling, width/2, 45); // Display the image to this position
    image(floor, width/2, 385); // Display the image to this position
  }
}
