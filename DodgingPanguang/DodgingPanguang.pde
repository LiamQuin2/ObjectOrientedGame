ArrayList<Icicles> ice;
Atmosphere atmo;
Panguin pan;
int gameState = 0;

void setup() {
  size(400, 400);
  imageMode(CENTER);
  noStroke();
  atmo = new Atmosphere();
  pan = new Panguin();
  ice = new ArrayList<Icicles>();
}

void draw() {
  if (gameState == 0) (
  
  } else if (gameState == 1) {
    background(209, 237, 255);
  
    pan.display();
    pan.keyPressed();
  
    for (int i = 0; i < ice.size(); i++) {
      ice.get(i).display();
      ice.get(i).move();
    }
  
    if (frameCount % 50 == 0) {
      Icicles s = new Icicles(random(width), 0);
      ice.add(s);
    }
  
    atmo.display();
  }
}
