// the pink Dot example from module 1 for Algorithms topic 1
// Angelika Mader - April 2020

// words are created by mouse click
LetterManager dots; 

void setup(){
  size(500,500);
  characters = readCharacters();
  dots = new LetterManager();
}
WordManager words; 

void setup(){
  fullScreen();
  words = new WordManager();
  noStroke();
}

void draw(){
  background(0);
  words.update();
  words.render(); 
}

void mousePressed(){        
  words.mousePressedEvent();
}
