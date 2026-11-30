String[] characters;

//  this class is tha manager of the objects of class Dot

String[] readCharacters(){
  String[] lines = loadStrings("I see now that the circumstances of.txt");
  if (lines == null) {
    println("Could not find the text file.");
    return new String[0];
  }

  String content = join(lines, "");
  content = content.replaceAll("\\s+", "");
  content = content.replace("'", "");
  String[] result = content.split("");
  return result;
}
class LetterManager {

  // one moving character is stored for each character in the text
  Letter[] letters;
  // number of dots that is created already
  int Lgenerated;

  LetterManager() {
    letters = new Letter[characters.length];
  }

  void update() {
    // collision detection
    for (int k=0; k<Lgenerated-1; k++) {   
      for (int l=k+1; l<Lgenerated; l++) { 
        collide( letters[k], letters[l]);
      }
    }
    
    // movement
    for (int k=0; k<Lgenerated; k++) {         
      letters[k].update();
    }
  }

  void render() {
    for (int k=0; k<Lgenerated; k++) {           
      letters[k].render();
    }
  }

  void collide(Letter letters1, Letter letters2) {
    // compare each dot with all dots having a higher index
    // where the actual highest index is i

    float xDist = letters2.xPos+letters2.xSpeed - letters1.xPos-letters1.xSpeed;
    float yDist = letters2.yPos+letters2.ySpeed - letters1.yPos-letters1.ySpeed;
    float distance = sqrt(xDist*xDist + yDist*yDist);
    float minDist = letters1.radius + letters2.radius;

    if (distance < minDist) {    // physics of collission
      xDist = letters2.xPos - letters1.xPos;
      yDist = letters2.yPos - letters1.yPos;
      float distLength = sqrt(xDist * xDist + yDist * yDist);
      xDist = xDist / distLength;  // normalizing
      yDist = yDist / distLength;  // normalizing
      float speed1 = sqrt ( letters1.xSpeed * letters1.xSpeed + letters1.ySpeed * letters1.ySpeed);
      float speed2 = sqrt ( letters2.xSpeed * letters2.xSpeed + letters2.ySpeed * letters2.ySpeed);
     
      float angle = atan2(yDist, xDist);
      float angle1 = angle - atan2(letters1.ySpeed, letters1.xSpeed);
      float angle2 = angle - atan2(letters2.ySpeed, letters2.xSpeed);
       
      float cosine1 = cos(angle1) * speed1 ;
      float cosine2 = cos(angle2) * speed2;

      float xA1 = cosine1 * xDist ;  // goes to dot 2
      float yA1 = cosine1 * yDist ;  // idem
      float xB1 = letters1.xSpeed - xA1;// stays at dot1
      float yB1 = letters1.ySpeed - yA1; //idem
      
      float xA2 = cosine2 * xDist ;  // goes to dot 1
      float yA2 = cosine2 * yDist ;  // idem
      float xB2 = letters2.xSpeed - xA2;  // stays at dot2
      float yB2 = letters2.ySpeed - yA2;  //idem
       
      // visualizing the vectors for debugging
      // stroke(200);
      //printVector(dot1.xPos, dot1.yPos, dot1.xSpeed, dot1.ySpeed);
      //printVector(dot1.xPos, dot1.yPos, xA1, yA1);
      //printVector(dot1.xPos, dot1.yPos, xB1, yB1);
      
      //printVector(dot2.xPos, dot2.yPos, dot2.xSpeed, dot2.ySpeed);
      //printVector(dot2.xPos, dot2.yPos, xA2, yA2);
      //printVector(dot2.xPos, dot2.yPos, xB2, yB2);
           
      letters1.setSpeed(xB1+xA2, yB1+yA2);  
      letters2.setSpeed(xB2+xA1, yB2+yA1);  
      
      //stroke(0,0,100);
      //printVector(dot1.xPos, dot1.yPos, dot1.xSpeed, dot1.ySpeed);
      //printVector(dot2.xPos, dot2.yPos, dot2.xSpeed, dot2.ySpeed);     
    }
  }
 
  // printVector method used for debugging only
  void printVector(float x, float y, float dx, float dy){
    line(x,y,x+ 20* dx, y+ 20 *dy);
    circle(x+ 20 *dx, y+20 *dy,2);
  }
  
  void  mousePressedEvent() {
     // a new dot is only created here!
    if ( Lgenerated < characters.length) {
      Letter newCandidate = new Letter(characters[Lgenerated]);
      // I do not want to create overlapping dots, does not look nice
      boolean addThisLetter = true;
      for (int i = 0; i<Lgenerated; i++) {
        if (dist(letters[i].xPos, letters[i].yPos, newCandidate.xPos, newCandidate.yPos) < (letters[i].radius + newCandidate.radius)) {
          addThisLetter = false;
        };
      };
      if (addThisLetter) {
        letters[Lgenerated] = newCandidate;
        Lgenerated++;
      }
    };
  }
   void clear() {
    Lgenerated= 0;
    letters = new Letter[characters.length];
  }
}
