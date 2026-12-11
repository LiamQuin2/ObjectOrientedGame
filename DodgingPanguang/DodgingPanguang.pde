ArrayList<Icicles> ice;
Atmosphere atmo;
Panguin pan;
StartMenu sm;
float gameState = 0; // Game state will allow me to have the game menu the state you start in and the gameplay the second state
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
  // Check if the mouse cursor is hovering over the start button's boundaries
  if (mouseX < 275 && mouseX > 125 && mouseY > 250 && mouseY < 290) {   // The hitbox for the start button
    if (mousePressed == true) { // If a mouse button is pressed, switch the gamestate to 1 (to the gameplay)
      gameState = 1;
    }
  }

  // start menu
  if (gameState == 0) {
    sm.display();
    if (dead) { // When you die, the Panguang Dodging text will be replaced with the Game Over text
      text("Game Over", width/2, 175);
    }
    if (!dead) { // The first start menu will have Panguang Dodging but wont show up when you die
      text("Panguang Dodging", width/2, 175);
    }
    // in game
  } else if (gameState == 1) {
    if (dead) {
      dead = !dead; // Reset the player's dead state when starting a new round
    }
    background(209, 237, 255);
    pan.display();
    atmo.display();
    for (int i = 0; i < ice.size(); i++) { // Go through the whole ArrayList by getting its size
      ice.get(i).display(); // Every icicle it gets, display it
      ice.get(i).move(); // Every icicle it gets, display the movement
    }

    // Spawn a new icicle at a random x-coordinate at the top of the screen every 50 frames
    if (frameCount % 50 == 0) {
      Icicles s = new Icicles(random(width), 0);
      ice.add(s);
    }

    // Check for collisions between the player and every active icicle
    for (Icicles i : ice) {
      // Calculate the distance between the player's hitbox and the current icicle
      float space = dist(pan.pos.x, pan.pos.y - 50, i.position.x, i.position.y);

      // If the icicle hits the player (distance is 30 pixels or less), trigger Game Over
      if (space <= 30) {
        pan.pos.x = 200; // Reset the player's horizontal position to the center
        gameState = 0; // Return to the menu screen
        dead = true; // Flag the player as dead so "Game Over" displays
        ice.remove(i); // Remove the icicle that hit the player
      }
    }
  }
}

void keyPressed() {
  if (key == 'a' || keyCode == LEFT || key == 'A') { // If the player hits the 'a' key whether it's capital or not, return true and move left
    moveL = true;
  }
  if (key == 'd' || keyCode == RIGHT || key == 'D') { // If the player hits the 'd' key whether it's capital or not, return true and move right
    moveR = true;
  }
}
void keyReleased() {
  if (key == 'a' || keyCode == LEFT || key == 'A') { // If the player releases the 'a' key, return false and stop
    moveL = false;
  }
  if (key == 'd' || keyCode == RIGHT || key == 'D') { // If the player releases the 'd' key, return false and stop
    moveR = false;
  }
}
