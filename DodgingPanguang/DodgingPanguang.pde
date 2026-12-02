Atmosphere atmo;

void setup() {
  size(400, 400);
  imageMode(CENTER);
  atmo = new Atmosphere();
}

void draw() {
  background(255);
  
  atmo.display();
}
