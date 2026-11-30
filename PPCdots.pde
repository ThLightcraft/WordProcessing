// the pink Dot example from module 1 for Algorithms topic 1
// Angelika Mader - April 2020

// Dots are created by mouse click

LetterManager dots; 

void setup(){
  size(500,500);
  characters = readCharacters();
  dots = new LetterManager();
}

void draw(){
  background(0);
  dots.update();
  dots.render(); 
}

void mousePressed(){        
  dots.mousePressedEvent();
}
