class Word {
  color col;
  PVector pos;
  PVector vel;
  String content;

  Word(String _content, PVector _pos, PVector _vel, color _col) {
    content = _content;
    pos = _pos;
    vel = _vel;
    col = _col;
  }

  void render() {
    fill(col);
    text(content, pos.x, pos.y);
  }

  void update() {
    pos.add(vel);

    if (pos.y > height) {
      pos.y = 0;
    }

    if (pos.y < 0) {
      pos.y = height;
    }

    if (pos.x > width) {
      pos.x = 0;
    }

    if (pos.x < 0) {
      pos.x = width;
    }
  }
}
