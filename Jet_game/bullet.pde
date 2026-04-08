//bullet interaction using for loop, condition code, array for animation and boolean to fire the bullet.
class Bullet {// Define the Bullet class for the projectile shot by the jet,update's value and status

  PVector pos;// bullet's current position on the screen

  PVector vel;// bullet's movement speed, moving forward

  PVector acc;

  boolean active;// Track whether the bullet is currently being fired in the game

  Bullet(float tempX, float tempY) {// Constructor that creates a bullet at a starting position

    pos = new PVector(tempX, tempY);// Set the bullet's starting position using x and y values

    vel = new PVector(0, -15);// Give the bullet an upward speed so it moves toward the top of the screen, no changin in x

    acc = new PVector(0, 0);// Start with no acceleration changing the bullet's speed

    active = false;// make the bullet inactive until the player shoots it,keep status to false
  }

  void move() {// Update the bullet's movement every frame

    vel.add(acc);// Add acceleration

    pos.add(vel);// Add velocity

    if (pos.y < 0) {// Check if the bullet has moved past the top edge of the screen
      active = false;// Deactivate the bullet so it disappears and can be reused, reduce stress for computer
    }
  }

  void display() {// Draw the bullet on the screen

    fill(255, 0, 0);// Set the bullet color to red

    noStroke();

    ellipse(pos.x, pos.y, 12, 20);// Draw the bullet as an oval at its current position
  }
}
