ArrayList<Icicles> ice;

void setup() {
  size(400, 400);
  imageMode(CENTER);
  noStroke();
  atmo = new Atmosphere();
  pan = new Panguin();
  ice = new ArrayList<Icicles>();
}

void draw() {
  background(255);

  for (int i = 0; i < ice.size(); i++) {
    ice.get(i).display();
    ice.get(i).move();
  }

  if (frameCount % 50 == 0) {
    Icicles s = new Icicles(random(width), 0);
    ice.add(s);
  }
}
