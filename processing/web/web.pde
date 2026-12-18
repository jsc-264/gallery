import processing.video.*;

ArrayList<PVector> locations = new ArrayList<PVector>();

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
}

void draw() {
  background(0);
  if (cam.available() == true) {
    cam.read();
  }

  cam.loadPixels();
  
  for (int y = 0; y < cam.height; y++){
    for (int x = 0; x < cam.width; x++){
      int index = x+y*width;
      color pix = cam.pixels[index];
      if (brightness(pix) > 127 && random(1) < 0.001){
        locations.add(new PVector(x, y));
      }
    }
  }
  
  cam.updatePixels();
  // The following does the same, and is faster when just drawing the image
  // without any additional resizing, transformations, or tint.
  //set(0, 0, cam);
  
  for (PVector pos : locations){
    noFill();
    stroke(255);
    circle(pos.x, pos.y, 10);
  }
  
  locations.clear();
}
