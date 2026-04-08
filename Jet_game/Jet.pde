class Jet {// Define the Jet class, put all the jet's related value and function

  PVector pos;// jet's position on the screen

  PVector vel;// The jet's movement speed in x and y directions

  PVector acc;// the jet's acceleration

  boolean alive;// check the alive condition of the jet

  Jet(float tempX, float tempY) {// Constructor that creates a jet at a starting position, using tempx and y is because jet's xy is changing all the time.

    pos = new PVector(tempX, tempY);// Create the position vector using the given x and y values

    vel = new PVector(0, 0);// Start with no movement speed in any direction

    acc = new PVector(0, 0);// no acceleration affecting the jet when game start

    alive = true;// Set the jet as alive when it is first created
  }

  void move() {// Update the jet's movement every frame

    vel.add(acc); // add acceleration to velocity

    pos.add(vel);// add velocity to position so the jet moves on the screen

    pos.x = constrain(pos.x, 45, 450);// Keep the jet fly inside this screen boundaries

    pos.y = constrain(pos.y, 40, 750);
  }

  void display() {// Draw the jet image at its current position

    image(jetImage[jetFrame], pos.x, pos.y); // show the current animation frame of the jet on screen
  }
}
