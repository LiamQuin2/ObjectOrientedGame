class Icicles {
  PImage ice;
  PVector position;
  PVector velocity;
  PVector acceleration;
  float gravity = 0.1; // Set the gravity to 0.1
  

  Icicles(float tempX, float tempY) {
    position = new PVector(random(tempX), tempY); // Give position PVector a random X value (up to tempX) and a starting Y value
    velocity = PVector.random2D().mult(random(0, 0)); // Create a random 2D direction vector and multiply by 0 (sets initial speed to 0)
    ice = loadImage("Icicle.png");
  }

  void display() {
    image(ice, position.x, position.y); // Display the image to this position
  }

  void move() {
    velocity = velocity.add(0, gravity); // Add gravity to the Y-axis of velocity so the icicle accelerates downward

    position.add(velocity); // Update the icicle's position by adding its current velocity
  }
}
