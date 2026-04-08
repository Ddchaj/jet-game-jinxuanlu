//I give each game paper one values to represent it's status. by using the 'if'conditional code,to switch the game status value can change the whole game page.
// Insert all the the image that used in the game
PImage[] jetImage;//image for jet, using arraylist is because to include the animation of the flame of the jet
PImage monsterImage;//image for monster
PImage mapImage;//image for map
PImage[] boomImage;//image for the boom animation

Jet jet;//Create object for jet

Bullet[] bullets = new Bullet[25];//create object for bullets, using arraylist to make 25 bullet exsit at the same time

Monster[] monsters = new Monster[6];//create object for monster, using arraylist therefore can have 6 monsters at the same time

float background1 = 400;// y axis of two background, using two same background image to make loop, create the feeling that the jet is flying forward
float background2 = -400;//the different of the two value add up to  800,therefore can cover all the blank space as the map size = 800

float backgroundSpeed = 5;//The speed movement of the background

int score = 0;//Variables for the score system in the game, the score values change base on how many monster player killed

int jetFrame = 0;//the number of frame in the animation 

int gameState = 0;//value set for creating game status, when number is 0 = main page, 1=game page,2= died page.
//defalt the game value is 0, which mean enter the game in the main page.

void setup() {
  size(500, 800);//size for paper

  frameRate(60);//Set the frame to 60, make the animation and the game image looks smooth.

  imageMode(CENTER);//all the image draw from the center

  jetImage = new PImage[6];//create array to store 6 images for the jet animation frames
  for (int i = 0; i < jetImage.length; i++) {//a loop to load every jet image one by one
    jetImage[i] = loadImage("jet smoke " + (i + 1) + ".png");//load the image in order from jet smoke 1, to 6
    jetImage[i].resize(180, 180);//resize all the image to 180*180,make the jet in asitable size, and make sure all the animation image is in the same size
  }

  boomImage = new PImage[6];//create array to store 6 image for boom animation
  for (int i = 0; i < boomImage.length; i++) {//loop to load all the 6 frame animation
    boomImage[i] = loadImage("boom" + (i + 1) + ".png");//load the image in the order from 1 to 6
    boomImage[i].resize(180, 180);//resize the image to 180*180
  }

  monsterImage = loadImage("monster.png");//load the monster image to use as the apperance of the monster

  mapImage = loadImage("map.png");//load the map image use as background

  monsterImage.resize(250, 250);//size change of monster image
  mapImage.resize(500, 800);//size change of map size

  jet = new Jet(250, 700);//create the jet object in the starting position of x250,y700
  jet.alive = true;//set the jet condition alive therefore, the jet is able to control in the start of game.
  //Boolean use to make the died page, when jet.alive = false

  for (int i = 0; i < bullets.length; i++) {//use loop to create max 25 bullet objects
    bullets[i] = new Bullet(0, 0);//the bullet position is in 0,0 cuz the bullet is create in the same position of jet when space key is pressed
    bullets[i].active = false;//set the active condition of bullet to false
  }

  for (int i = 0; i < monsters.length; i++) {//loop to create 6 monster objects
    monsters[i] = new Monster(random(100, 400), random(-600, -50));//Set each monster in a random position above the sceen, make each monster in different position and enter into the map in different time
  }
}

void draw() {
  background(255);//clean the background to white in every frame

  jetFrame = jetFrame + 1;//the frame count for the jet flame animation
  if (jetFrame >= jetImage.length) {//loop the animation back to 0 when it reach to the end of thr array
    jetFrame = 0;//back and start with frame 0
  }

  if (gameState == 0) {//show the main menu page when the game state is 0, defalt value.
    background(30, 40, 80);//dark blue color for background of the menu page

    fill(255);//test color to white
    textAlign(CENTER, CENTER);//make all the text in center, easlier to set value to keep the words in center position

    textSize(36);//size of the test
    text("Jet Game", 250, 220);//title of the game，x in the center of the game

    fill(100, 180, 255);//color of the starting button
    rectMode(CENTER);//draw from center point
    rect(250, 420, 200, 70);// size of the button

    fill(255);//white color of the words
    textSize(24);//size of the words
    text("START", 250, 420);//start button
  }

  if (gameState == 1) {//the game start when the game state =1, value change from 0 = 1
 
    background1 = background1 + backgroundSpeed;//game background with the image start moving down
    background2 = background2 + backgroundSpeed;// second backgound move after the background 1 create image loop, make the jet looks like flying 

    if (background1 >= 1200) {//when the first background reach to end , transfer to the top again
      background1 = background2 - 800;
    }

if (background2 >= 1200) {// // If the second background moves off the bottom of the screen, place it above the first background
      background2 = background1 - 800;//reposition the second map so the loop continue
    }

    // Draw the two image as the background
    image(mapImage, 250, background1);
    image(mapImage, 250, background2);

    // Score system in side the game
    fill(0);
    textAlign(LEFT, TOP);//// align the score text to the top-left corner
    textSize(30);//set the score text size
    text("Score: " + score, 20, 20);//// display the current score in the top-left corner

    if (jet.alive == true) {//Update and display the jet only when alive = true
      jet.move();// jet's movement based on its current velocity and acceleration
      jet.display();// Draw the jet on the screen
    }

    for (int i = 0; i < monsters.length; i++) {// Update and display every monster in the array
      monsters[i].move();// Update the movement of the monster
      monsters[i].display();// display the monster
    }

    for (int i = 0; i < bullets.length; i++) {// Update and check for every bullet
      if (bullets[i].active == true) {// Update, display, and check collisions for every bullet
        bullets[i].move();// Move the current bullet's position upward
        bullets[i].display();// Display of the bullet

        for (int j = 0; j < monsters.length; j++) {// Check whether this bullet hits any monster,using for loop to check and update the condition of each bullet
          // If the bullet enters the collision area around the monster, count it as a hit
          if (bullets[i].pos.x > monsters[j].pos.x - 60 && bullets[i].pos.x < monsters[j].pos.x + 60 &&
              bullets[i].pos.y > monsters[j].pos.y - 60 && bullets[i].pos.y < monsters[j].pos.y + 60) {

           bullets[i].active = false; // Deactivate the bullet so it disappears after hitting a monster

            monsters[j].explode();// Start the display of the monster's explosion animation

            score = score + 1;// the value of the score add 1 after destroying a monster
          }
        }
      }
    }

    for (int i = 0; i < monsters.length; i++) {//check for each monster's status
     //Check whether the jet collides with any monster,game ends,use conditional function to test the area, if jet step into the monster's area, the condition start
      if (jet.pos.x > monsters[i].pos.x - 45 && jet.pos.x < monsters[i].pos.x + 45 &&
          jet.pos.y > monsters[i].pos.y - 45 && jet.pos.y < monsters[i].pos.y + 45) {

        jet.alive = false;// Set the jet to dead so it stops behaving like a live player object
        gameState = 2;// Change the game state to 2 to show the death screen
      }
    }
  }

 
  if (gameState == 2) {// Show the death screen when the game state is 2
    background(30, 40, 80);// The background color for the death screen

    fill(255);// text color to white
    textAlign(CENTER, CENTER);//makesure the text is in the middle
    textSize(36);//size of the text
    text("You Died", 250, 220);// show the death message

    textSize(24);// Set the size of the final score text
    text("Final Score: " + score, 250, 300);// Display the player's final score

// Draw the restart button for the page
    fill(100, 180, 255);
    rectMode(CENTER);
    rect(250, 420, 200, 70);

    fill(255);
    textSize(24);
    text("RESTART", 250, 420);
  }
}

void mousePressed() {//use mousepressed function to make the page switching interaction with button
 
  if (gameState == 0) { // Check for a mouse click on the start button when the game is on the main menu
    if (mouseX > 150 && mouseX < 350 && mouseY > 385 && mouseY < 455) { // If the mouse is inside the button area, begin the game
      startGame();
    }
  }

  if (gameState == 2) {  // Check for a mouse click on the  button when the game is on the death screen
    if (mouseX > 150 && mouseX < 350 && mouseY > 385 && mouseY < 455) {// If the mouse is inside the  button area, restart the game
      startGame();// Restart the game
    }//as the button in both page is the same therefore, the trager value  is the same, only different in the game statues
  }
}

void keyPressed() {//keypressed for the function of jet's movement control
if (gameState == 1) {// Only can been controlled  in the game page.
//I set for both small letter and capital letter for better game play experience,aviod player accidently turned/off on caps lock
// If the player presses A, move the jet to the left
    if (key == 'a' || key == 'A') {
      jet.vel.x = -10; // horizontal velocity with negative value
    }

// If the player presses D, move the jet to the right
    if (key == 'd' || key == 'D') {
      jet.vel.x = 10; // horizontal velocity with positive value
    }

// If the player presses W, move the jet upward
    if (key == 'w' || key == 'W') {
      jet.vel.y = -10;// vertical velocity with negative value
    }

 // If the player presses S, move the jet downward
    if (key == 's' || key == 'S') {
      jet.vel.y = 10; // If the player presses S, move the jet downward
    }

    if (key == ' ') {// If the player presses the space bar, fire a bullet
      for (int i = 0; i < bullets.length; i++) {// Search for an inactive bullet that can be reused,by testing the bullet active condition in false
        if (bullets[i].active == false) {// Use the  bullet that is not  active, therefore can be used to change to active
          bullets[i].pos.x = jet.pos.x;// Set the bullet's x position to the jet's current x position,to make the jet fire the bullet
          bullets[i].pos.y = jet.pos.y - 30;// Set the bullet's x position to the jet's current x position

         
          bullets[i].vel.x = 0;// bullet's horizontal velocity to 0, so it travels straight
          bullets[i].vel.y = -15;// Make the bullet travels forward

          bullets[i].active = true;//if the bullet been fired change the condition to true
          break;// Stop searching after one bullet has been fired，stop the loop to keep continue finding the unused bullet
        }
      }
    }
  }

  // If the player presses h/H,reprensent 'Home', return to the main menu
  if (key == 'h'|| key == 'H' ) {
    gameState = 0; // Change the game state back to the main menu
  }
}

void keyReleased() {
// Only check the  key releasescwhen the game is running in game page
  if (gameState == 1) {

// If the player releases a left or right movement key, stop horizontal movement
    if (key == 'a' || key == 'A' || key == 'd' || key == 'D') {
      jet.vel.x = 0; // Set the jet's horizontal velocity to 0
    }

// If the player releases an up or down movement key, stop vertical movement
    if (key == 'w' || key == 'W' || key == 's' || key == 'S') {
      jet.vel.y = 0;// If the player releases an up or down movement key, stop vertical movement
    }
  }
}

void startGame() {// Set the game state to 1 so the main gameplay begins

  gameState = 1;

  score = 0;// reset the score to 0 for a new game


  jet.alive = true; // Make all the value to the defalt status for new game. Is the same in every new game
  jet.pos.x = 250; // Make sure the jet is stay in the right x/y position
  jet.pos.y = 700;  
  jet.vel.x = 0; //make sure no movement if the player didn't pressed
  jet.vel.y = 0;
  jet.acc.x = 0; 
  jet.acc.y = 0; 
background1 = 400;  // Reset the first background image to its starting position
  background2 = -400;  // Reset the second background image to its starting position

// Reset every monster so they respawn in fresh positions,move down from the top
  for (int i = 0; i < monsters.length; i++) {
    monsters[i].reset(); // Call the monster reset function
  }

// Hide all bullets so no old bullets remain from the previous game
  for (int i = 0; i < bullets.length; i++) {
    bullets[i].active = false;// Set each bullet to inactive
  }
}
