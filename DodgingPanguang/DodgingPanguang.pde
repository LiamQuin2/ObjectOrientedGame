ArrayList<Icicles> ice;
Atmosphere atmo;
Panguin pan;
StartMenu sm;
float gameState = 0;
boolean dead;
boolean moveL;
boolean moveR;

void setup() {
  size(400, 400);
  imageMode(CENTER);
  textAlign(CENTER);
  noStroke();
  atmo = new Atmosphere();
  pan = new Panguin(width/2, 360);
  sm = new StartMenu();
  ice = new ArrayList<Icicles>();
}

void draw() {
  if (mouseX < 275 && mouseX > 125 && mouseY > 250 && mouseY < 290) {
    if (mousePressed == true) {
      gameState = 1;
    }
  }

  // start menu
  if (gameState == 0) {
    sm.display();
    if (dead) {
      text("Game Over", width/2, 175);
    }
    if (!dead) {
      text("Panguang Dodging", width/2, 175);
    }
    // in game
  } else if (gameState == 1) {
    if (dead) {
      dead = !dead;
    }
    background(209, 237, 255);
    pan.display();
    atmo.display();
    for (int i = 0; i < ice.size(); i++) {
      ice.get(i).display();
      ice.get(i).move();
    }

    if (frameCount % 50 == 0) {
      Icicles s = new Icicles(random(width), 0);
      ice.add(s);
    }

    for (Icicles i : ice) {
      float space = dist(pan.pos.x, pan.pos.y - 50, i.position.x, i.position.y);
      if (space <= 30) {
        pan.pos.x = 200;
        gameState = 0;
        dead = true;
        ice.remove(i);
      }
    }
  }
}

void keyPressed() {
  if (key == 'a' || keyCode == LEFT || key == 'A') {
    moveL = true;
  }
  if (key == 'd' || keyCode == RIGHT || key == 'D') {
    moveR = true;
  }
}
void keyReleased() {
  if (key == 'a' || keyCode == LEFT || key == 'A') {
    moveL = false;
  }
  if (key == 'd' || keyCode == RIGHT || key == 'D') {
    moveR = false;
  }
}
