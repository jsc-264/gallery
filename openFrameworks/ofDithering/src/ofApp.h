#pragma once

#include "ofMain.h"

class ofApp : public ofBaseApp {

public:
    void setup() override;
    void update() override;
    void draw() override;
    void keyPressed(int key) override;

    ofVideoGrabber vidGrabber;

    int camWidth;
    int camHeight;

    ofPixels frameData;
    ofTexture frame;

    int constantThreshold;
    float randomThreshold;
    float noiseThreshold;
    int bayer2[2][2] = {
        {0, 2},
        {3, 1}};

    int bayer4[4][4] = {
        {0, 8, 2, 10},
        {12, 4, 14, 6},
        {3, 11, 1, 9},
        {15, 7, 13, 5}};

    string state;
};
