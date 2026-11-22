PFont font;
color[] palette;

Word[] sentence;

void setup() {
  size(500, 500);
  textAlign(CENTER, CENTER);
  blendMode(MULTIPLY);

  palette = new color[3];
  palette[0] = color(200, 0, 0, 99);
  palette[1] = color(0, 0, 200, 99);
  palette[2] = color(200, 200, 0, 99);
  palette[3] = color(0, 99);

  font = createFont("./Coolvetica Rg.otf", 128);
  textFont(font);

  sentence = new Word[palette.length];
  for (int i = 0; i < palette.length; i++) {
    int dir;
    if (i % 2 == 0) {
      dir = i+1;
    } else {
      dir = -(i+1);
    }
    sentence[i] = new Word("MURIEL", new PVector(width/2, height/2+1), new PVector(0, dir), palette[i]);
  }
}

void draw() {
  background(232, 227, 207);

  for (int i = 0; i < sentence.length; i++) {
    Word w = sentence[i];
    w.update();
    w.render();
  }

  saveFrame("gif/muriel-###.png");

  if (sentence[0].pos.y == height/2){
    exit();
  }
}
