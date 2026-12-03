class Atmosphere {
  PImage ceiling;
  PImage floor;

  Atmosphere() {
    ceiling = loadImage("CaveCeiling.png");
    floor = loadImage("CaveFloor.png");
  }
  
  void display() {
    image(ceiling, width/2, 45);
    image(floor, width/2, 385);
  }
}
