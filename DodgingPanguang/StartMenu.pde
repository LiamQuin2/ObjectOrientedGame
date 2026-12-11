class StartMenu {
  PImage smBg;
  PImage smStart;

  StartMenu() {
    smBg = loadImage("StartMenuBG.png");
    smStart = loadImage("StartButton.png");

    textSize(35);
  }

  void display() {
    image(smBg, width/2, height/2, 400, 400); // Display the image to this position
    image(smStart, width/2, 275); // Display the image to this position
  }
}
