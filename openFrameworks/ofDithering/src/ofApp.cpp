#include "ofApp.h"

//--------------------------------------------------------------
void ofApp::setup(){
    ofBackground(0, 0, 0);
    camWidth = 640;
    camHeight = 480;

    vidGrabber.setVerbose(true);

    vidGrabber.setup(camWidth, camHeight);
}

//--------------------------------------------------------------
void ofApp::update(){
    vidGrabber.update();
    frameData = vidGrabber.getPixels();

        ofColor pixCol;
    for (int y = 0; y < frameData.getHeight(); y++) {
        for (int x = 0; x < frameData.getWidth(); x++) {
            pixCol = frameData.getColor(x, y);

            frameData.setColor(x, y, pixCol);
        }
    }

    frame.loadData(frameData);
}

//--------------------------------------------------------------
void ofApp::draw(){
    frame.draw(0, 0, ofGetWidth(), ofGetHeight());
}

//--------------------------------------------------------------
void ofApp::keyPressed(int key){

}