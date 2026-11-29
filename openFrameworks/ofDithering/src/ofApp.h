#pragma once

#include "ofMain.h"

class ofApp : public ofBaseApp{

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
};
