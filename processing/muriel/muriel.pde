PFont font;
color[] palette;

Word[] sentence;

int alpha = 99;
boolean recording = false;

void setup() {
  size(500, 500);
  textAlign(CENTER, CENTER);
  blendMode(MULTIPLY);

  palette = new color[7];
  for (int i = 0; i < palette.length; i++) {
    palette[i] = color(random(255), random(255), random(255));
  }
  // palette[0] = color(200, 0, 0, alpha); // red
  // palette[1] = color(0, 200, 0, alpha); // green
  // palette[2] = color(0, 0, 200, alpha); // blue
  // palette[3] = color(0, 200, 200, alpha); // cyan
  // palette[4] = color(200, 0, 200, alpha); // magenta
  // palette[5] = color(200, 200, 0, alpha); // yellow
  // palette[6] = color(0, 0, 0, alpha); // black


  font = createFont("./Coolvetica Rg.otf", 128);
  textFont(font);

  sentence = new Word[palette.length];
  for (int i = 0; i < palette.length; i++) {
    int dirX, dirY;
    if (i % 2 == 0) {
      dirX = i+1;
      dirY = -(i-1);
    } else {
      dirX = -(i+1);
      dirY = i-1;
    }
    sentence[i] = new Word("MURIEL", new PVector(width/2, height/2+1), new PVector(dirX, dirY), palette[i]);
  }
}

void draw() {
  background(232, 227, 207);

  for (int i = 0; i < sentence.length; i++) {
    Word w = sentence[i];
    w.update();
    w.render();
  }

  if (recording) {
    saveFrame("gif/muriel-###.png");

    if (sentence[0].pos.y == height/2) {
      exit();
    }
  }
}
