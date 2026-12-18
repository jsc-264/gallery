import processing.video.*;

ArrayList<Point> locations = new ArrayList<Point>();

Capture cam;

void setup() {
  size(640, 480);

  String[] cameras = Capture.list();

  if (cameras.length == 0) {
    println("There are no cameras available for capture.");
    exit();
  } else {
    println("Available cameras:");
    for (int i = 0; i < cameras.length; i++) {
      println(cameras[i]);
    }

    // The camera can be initialized directly using an
    // element from the array returned by list():
    cam = new Capture(this, cameras[0]);
    cam.start();
  }

  stroke(255);
}

void draw() {
  background(0);
  if (cam.available() == true) {
    cam.read();
  }


  for (int y = 0; y < cam.height; y++) {
    for (int x = 0; x < cam.width; x++) {
      int index = x+y*width;
      color pix = cam.pixels[index];
      float bright = brightness(pix);
      float prob = map(bright, 0, 255, 0.00001, 0.01);
      if (random(1) < prob) {
        locations.add(new Point(x, y, bright));
      }
    }
  }
  println(locations.size());
  cam.updatePixels();
  // The following does the same, and is faster when just drawing the image
  // without any additional resizing, transformations, or tint.
  //set(0, 0, cam);

  for (Point pos : locations) {
    for (Point other : locations) {
      if (pos == other) {
        continue;
      }
      float d = pos.getDist(other);

      if (d < 50) {
        pos.drawBetween(other);
      }
    }
    //noFill();
    //stroke(255);
    //circle(pos.x, pos.y, 10);
  }

  locations.clear();
}
