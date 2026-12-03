class Icicles {
  PImage ice;
  PVector position;
  PVector velocity;
  float gravity = 0.1;
  float acceleration;

  Icicles(float tempX, float tempY) {
    position = new PVector(random(tempX), tempY);
    velocity = PVector.random2D().mult(random(0, 0));
    ice = loadImage("Icicle.png");
  }

  void display() {
    image(ice, position.x, position.y);
  }
  
  void move() {
    velocity = velocity.add(0, gravity); 
    
    position.add(velocity);
  }
}
