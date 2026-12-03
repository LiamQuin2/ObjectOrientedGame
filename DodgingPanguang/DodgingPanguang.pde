StartMenu sm;

void setup() {
  imageMode(CENTER);
  textAlign(CENTER);
  size(400, 400);
  sm = new StartMenu();
}

void draw() {
  background(255);
  
  sm.display();
}
