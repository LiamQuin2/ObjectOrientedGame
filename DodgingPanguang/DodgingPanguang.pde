Atmosphere atmo;

void setup() {
  size(400, 400);
  imageMode(CENTER);
  noStroke();
  atmo = new Atmosphere();
}

void draw() {
  background(209, 221, 255);
  
  atmo.display();
}
