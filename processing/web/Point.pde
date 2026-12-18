class Point {
  PVector pos;
  float bright;
  boolean drawn;

  Point(int x, int y, float _bright) {
    pos = new PVector(x, y);
    bright = _bright;
    drawn = false;
  }

  float getDist(Point other) {
    return dist(pos.x, pos.y, other.pos.x, other.pos.y);
  }

  void drawBetween(Point other) {
    if (!drawn && !other.drawn) {
      float strokeBright = (bright + other.bright) / 2;
      stroke(strokeBright);
      line(pos.x, pos.y, other.pos.x, other.pos.y);
      drawn = true;
      other.drawn = true;
    }
  }
}
