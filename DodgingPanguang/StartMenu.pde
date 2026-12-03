class StartMenu {
  PImage smBg;
  PImage smStart;

  StartMenu() {
    smBg = loadImage("StartMenuBG.png");
    smStart = loadImage("StartButton.png");

    textSize(35);
  }

  void display() {
    image(smBg, width/2, height/2, 400, 400);
    image(smStart, width/2, 275);

    text("Panguang Dodging", width/2, 175);
  }

}
