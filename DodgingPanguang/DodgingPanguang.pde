Panguin pan;

float direction = 1; // -1 means Left, 1 means Right

void setup() {
  imageMode(CENTER);
  size(400, 400);
  pan = new Panguin();
}

void draw() {
  background(255);

  pan.display();
  pan.keyPressed();
}
