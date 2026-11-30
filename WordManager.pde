int MAX_WordS = 1000;

//  this class is tha manager of the objects of class Word
class WordManager {

  //this makes an array of 30 Words
  Word[] Word = new Word[MAX_WordS]; 
  // number of Words that is created already
  int generated;
  
  String[] words;
  
  WordManager() {
    String [] lines = loadStrings("text.txt"); //loads the text file and stores it in lines
    String content = join(lines, " "); // joins all the lines together seperated by spaces
    words = splitTokens(content, " "); // seperates that one big line in to words by splitting it at the spaces
  }

  void update() {
    // collision detection
    for (int k=0; k<generated-1; k++) {   
      for (int l=k+1; l<generated; l++) { 
        collide( Word[k], Word[l]);
      }
    }
    
    // movement
    for (int k=0; k<generated; k++) {         
      Word[k].update();
    }
  }

  void render() {
    for (int k=0; k<generated; k++) {           
      Word[k].render();
    }
  }

  void collide(Word Word1, Word Word2) {
    // compare each Word with all Words having a higher index
    // where the actual highest index is i

    float xDist = Word2.xPos+Word2.xSpeed - Word1.xPos-Word1.xSpeed;
    float yDist = Word2.yPos+Word2.ySpeed - Word1.yPos-Word1.ySpeed;
    float distance = sqrt(xDist*xDist + yDist*yDist);
    float minDist = Word1.radius + Word2.radius;

    if (distance < minDist) {    // physics of collission
      xDist = Word2.xPos - Word1.xPos;
      yDist = Word2.yPos - Word1.yPos;
      float distLength = sqrt(xDist * xDist + yDist * yDist);
      xDist = xDist / distLength;  // normalizing
      yDist = yDist / distLength;  // normalizing
      float speed1 = sqrt ( Word1.xSpeed * Word1.xSpeed + Word1.ySpeed * Word1.ySpeed);
      float speed2 = sqrt ( Word2.xSpeed * Word2.xSpeed + Word2.ySpeed * Word2.ySpeed);
     
      float angle = atan2(yDist, xDist);
      float angle1 = angle - atan2(Word1.ySpeed, Word1.xSpeed);
      float angle2 = angle - atan2(Word2.ySpeed, Word2.xSpeed);
       
      float cosine1 = cos(angle1) * speed1 ;
      float cosine2 = cos(angle2) * speed2;

      float xA1 = cosine1 * xDist ;  // goes to Word 2
      float yA1 = cosine1 * yDist ;  // idem
      float xB1 = Word1.xSpeed - xA1;// stays at Word1
      float yB1 = Word1.ySpeed - yA1; //idem
      
      float xA2 = cosine2 * xDist ;  // goes to Word 1
      float yA2 = cosine2 * yDist ;  // idem
      float xB2 = Word2.xSpeed - xA2;  // stays at Word2
      float yB2 = Word2.ySpeed - yA2;  //idem
       
      // visualizing the vectors for debugging
      // stroke(200);
      //printVector(Word1.xPos, Word1.yPos, Word1.xSpeed, Word1.ySpeed);
      //printVector(Word1.xPos, Word1.yPos, xA1, yA1);
      //printVector(Word1.xPos, Word1.yPos, xB1, yB1);
      
      //printVector(Word2.xPos, Word2.yPos, Word2.xSpeed, Word2.ySpeed);
      //printVector(Word2.xPos, Word2.yPos, xA2, yA2);
      //printVector(Word2.xPos, Word2.yPos, xB2, yB2);
           
      Word1.setSpeed(xB1+xA2, yB1+yA2);  
      Word2.setSpeed(xB2+xA1, yB2+yA1);  
      
      //stroke(0,0,100);
      //printVector(Word1.xPos, Word1.yPos, Word1.xSpeed, Word1.ySpeed);
      //printVector(Word2.xPos, Word2.yPos, Word2.xSpeed, Word2.ySpeed);     
    }
  }
 
  // printVector method used for debugging only
  void printVector(float x, float y, float dx, float dy){
    line(x,y,x+ 20* dx, y+ 20 *dy);
    circle(x+ 20 *dx, y+20 *dy,2);
  }
  
  void  mousePressedEvent() {
     // a new Word is only created here!
    if ( generated < MAX_WordS) {
      Word newCandidate = new Word(words[generated % words.length]);
      // I do not want to create overlapping Words, does not look nice
      boolean addThisWord = true;
      for (int i = 0; i<generated; i++) {
        if (dist(Word[i].xPos, Word[i].yPos, newCandidate.xPos, newCandidate.yPos) < (Word[i].radius + newCandidate.radius)) {
          addThisWord = false;
        };
      };
      if (addThisWord) {
        Word[generated] = newCandidate;
        generated++;
      }
    };
  }
}
