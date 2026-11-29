#include "ofApp.h"

//--------------------------------------------------------------
void ofApp::setup() {
    ofBackground(0, 0, 0);
    camWidth = 640;
    camHeight = 480;

    vidGrabber.setVerbose(true);

    vidGrabber.setup(camWidth, camHeight);

    constantThreshold = 255 / 2;
}

//--------------------------------------------------------------
void ofApp::update() {
    vidGrabber.update();
    frameData = vidGrabber.getPixels();

    ofColor pixCol;
    // constant threshold
    // for (int y = 0; y < frameData.getHeight(); y++) {
    //     for (int x = 0; x < frameData.getWidth(); x++) {
    //         pixCol = frameData.getColor(x, y);

    //         if (pixCol.getBrightness() < constantThreshold){
    //             pixCol = ofColor(0);
    //         } else {
    //             pixCol = ofColor(255);
    //         }

    //         frameData.setColor(x, y, pixCol);
    //     }
    // }

    // random threshold
    // ofSetRandomSeed(1);
    // for (int y = 0; y < frameData.getHeight(); y++) {
    //     for (int x = 0; x < frameData.getWidth(); x++) {
    //         pixCol = frameData.getColor(x, y);

    //         randomThreshold = ofRandom(255);

    //         if (pixCol.getBrightness() < randomThreshold) {
    //             pixCol = ofColor(0);
    //         } else {
    //             pixCol = ofColor(255);
    //         }

    //         frameData.setColor(x, y, pixCol);
    //     }
    // }

    // noise threshold
    // for (int y = 0; y < frameData.getHeight(); y++) {
    //     for (int x = 0; x < frameData.getWidth(); x++) {
    //         pixCol = frameData.getColor(x, y);

    //         noiseThreshold = ofNoise(x/25.0f, y/25.0f) * 255;

    //         if (pixCol.getBrightness() < noiseThreshold) {
    //             pixCol = ofColor(0);
    //         } else {
    //             pixCol = ofColor(255);
    //         }

    //         frameData.setColor(x, y, pixCol);
    //     }
    // }

    // bayer 2x2 threshold
    // for (int y = 0; y < frameData.getHeight(); y++) {
    //     for (int x = 0; x < frameData.getWidth(); x++) {
    //         pixCol = frameData.getColor(x, y);

    //         float bright = pixCol.getBrightness();
    //         float t = bayer2[x % 2][y % 2];
    //         float threshold = (t / 3.0f) * 255.0f;

    //         if (bright < threshold) {
    //             pixCol = ofColor(0);
    //         } else {
    //             pixCol = ofColor(255);
    //         }

    //         frameData.setColor(x, y, pixCol);
    //     }
    // }

    // bayer 4x4
    for (int y = 0; y < frameData.getHeight(); y++) {
        for (int x = 0; x < frameData.getWidth(); x++) {
            pixCol = frameData.getColor(x, y);

            float bright = pixCol.getBrightness();
            float t = bayer4[x % 4][y % 4];
            float threshold = (t / 15.0f) * 255.0f;

            if (bright < threshold) {
                pixCol = ofColor(0);
            } else {
                pixCol = ofColor(255);
            }

            frameData.setColor(x, y, pixCol);
        }
    }

    frame.loadData(frameData);
}

//--------------------------------------------------------------
void ofApp::draw() {
    frame.draw(0, 0, ofGetWidth(), ofGetHeight());
}

//--------------------------------------------------------------
void ofApp::keyPressed(int key) {
}