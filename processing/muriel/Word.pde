class Word {
  color col;
  float x;
  float y;
  String content;

  Word(String _content, float _x, float _y, color _col) {
    content = _content;
    x = _x;
    y = _y;
    col = _col;
  }

  void render() {
    fill(col);
    text(content, x, y);
  }
}
