Atmosphere atmo;
Panguin pan;

void setup() {
  imageMode(CENTER);
  size(400, 400);
  imageMode(CENTER);
  noStroke();
  atmo = new Atmosphere();
  pan = new Panguin();
}

void draw() {
  background(209, 221, 255);
  pan.display();
  pan.keyPressed();
  atmo.display();
}
