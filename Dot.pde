class Dot {

  color pinkish;      // a dot has a colour
  float xPos;         // a dot has an x-position
  float yPos;         // a dot has an y-position
  float radius;       // a dot has a radius;
  float xSpeed;           // the dot moves with some speed in x direction
  float ySpeed;           // the dot moves with some speed in y direction
  String word; //word variable

  //constructor: gives values to the variables
  Dot(String word) {
    this.word = word; //assign the word variable to the passed word from the dot manager
    //random pinkish colour
    pinkish = color(int(random(50, 180)), int(random(100, 255)), int(random(180, 255)));  //pinkish

    //random radius and position
    radius = random(10, 25);
    xPos = int(random(radius, width-radius));
    yPos = int(random(radius, height-radius));

    // random speed
    xSpeed = int(random(-4, 4));               // speed in x-direction
    ySpeed = int(random(-4, 4));               // speed in y-direction
  }

  void render() {
    //noStroke();
    fill(pinkish);
    
    // drawing the text instead of the dot
    textSize(20);
    textAlign(CENTER, CENTER);
    text(word, xPos, yPos);
  }

  void update() {
    //if the dot reaches the left wall or the right wall, it bounces
    if ((xPos > width - radius - xSpeed) || (xPos < radius - xSpeed)) {
      xSpeed = -xSpeed;
    }
    //if the dot reaches the top wall or the botton wall, it bounces
    if ((yPos > height - radius - ySpeed) || (yPos < radius - ySpeed)) {
      ySpeed = -ySpeed;
    }

    xPos = xPos + xSpeed;
    yPos = yPos + ySpeed;
  }

  void setSpeed(float xSpeed, float ySpeed) {
    this.xSpeed = xSpeed;
    this.ySpeed = ySpeed;
  }
}
