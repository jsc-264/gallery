PFont font;
color red, blue, yellow, black;

Word w;

void setup() {
  size(500, 500);
  textAlign(CENTER, CENTER);
  red = color(200, 0, 0, 90);
  blue = color(0, 0, 200, 90);
  yellow = color(200, 200, 0, 90);
  black = color(0);
  font = createFont("./Coolvetica Rg.otf", 128);
  textFont(font);

  w = new Word("MURIEL", width/2, height/2, red);
}

void draw() {
  background(232, 227, 207);

  w.render();
}
