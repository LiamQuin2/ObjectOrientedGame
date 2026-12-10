ArrayList<Icicles> ice;
Atmosphere atmo;
Panguin pan;
StartMenu sm;
float gameState = 0;

void setup() {
  size(400, 400);
  imageMode(CENTER);
  textAlign(CENTER);
  noStroke();
  atmo = new Atmosphere();
  pan = new Panguin();
  sm = new StartMenu();
  ice = new ArrayList<Icicles>();
}

void draw() {
  if (mouseX < 275 && mouseX > 125 && mouseY > 250 && mouseY < 290) {
    if (mousePressed == true) {
      gameState = 1;
    }
  }
  
  /*if () {
    gameState = 0;
    text("You Died", width/2, 150);
  }*/

  if (gameState == 0) {
    sm.display();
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
