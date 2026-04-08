//monster interaction include randomness movement, move in randan x and y at the same time keep moving toward player
//when monster touch the jet game over
//monster have explode animation using for loop and array.
class Monster {// Create monster class as enemy in the game for updating status

  PVector pos;// monster's current position on the screen

  PVector vel;// monster's movement speed 

  PVector acc;//monster's acceleration

  boolean exploding;// Track whether the monster is currently playing its explosion animation

  int explodeFrame;// Store which explosion image frame is being shown now

  int explodeDelay;// Time used to show the boom animation after the monster been killed

  Monster(float monsterX, float monsterY) {// Constructor that creates a monster with a starting position

    pos = new PVector(monsterX, monsterY);// monster's starting position in x and y

    vel = new PVector(random(-2, 2), random(3, 8));// Give the monster a random sideways and downward speed,want the monster move random in x but still keep forward consitently in y

    acc = new PVector(0, 0);//no acceleration affecting the monster

    exploding = false;// Set the monster to its normal state at the beginning

    explodeFrame = 0;// frame start at zero

    explodeDelay = 0;// Start the explosion timing counter at zero
  }

  void move() {// Update the monster's movement every frame

    if (exploding == false) {// Only move the monster when it is not exploding

      vel.add(acc);// Add acceleration to velocity

      pos.add(vel);// Add velocity to position

      if (pos.y > 900) {// if the monster has moved below the bottom of the screen
        reset();// Reset the monster to a new starting position above the screen
      }

      pos.x = constrain(pos.x, 45, 450);// Keep the monster inside the left and right screen boundaries
    }
  }

  void display() {// Draw the monster or its explosion animation on the screen

    if (exploding == false) { // Check whether the monster is still in its normal state
      image(monsterImage, pos.x, pos.y);// Draw the monster image at its current position
    } else {   // run the explosion animation when the monster is exploding
      image(boomImage[explodeFrame], pos.x, pos.y);

      explodeDelay = explodeDelay + 1;// Increase the timer used to control explosion animation speed

      if (explodeDelay % 1 == 0) {// Time to switch to the next explosion frame
        explodeFrame = explodeFrame + 1;   // move to the next image in the explosion animation
      }

      if (explodeFrame >= boomImage.length) {//Check whether all explosion frames have finished playing
        reset();// Reset the monster after the explosion animation ends
      }
    }
  }

  void explode() { // Start the monster's explosion animation

    exploding = true;// set monster into exploding state

    explodeFrame = 0; // Restart the frame

    explodeDelay = 0;// Reset the explosion timing counter
  }

  void reset() {// Reset the monster to a new position and normal state, send it to the top of the map (outside screen)

    pos = new PVector(random(100, 400), random(-600, -50));// Place the monster at a random position above the screen

    vel = new PVector(random(-2, 2), random(3, 8));// Give the monster a new random movement speed

    acc = new PVector(0, 0);// acceleration back to zero

    exploding = false;// Return the monster to its normal non-exploding state

    explodeFrame = 0; // 

    explodeDelay = 0;// //make sure all the valus is the same with the start of the defalt monster's values
  }
}
