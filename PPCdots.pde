// the pink Dot example from module 1 for Algorithms topic 1
// Angelika Mader - April 2020

// Dots are created by mouse click

DotManager dots; 

void setup(){
  fullScreen();
  dots = new DotManager();
  noStroke();
}

void draw(){
  background(0);
  dots.update();
  dots.render(); 
}

void mousePressed(){        
  dots.mousePressedEvent();
}
