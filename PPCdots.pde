// the pink Dot example from module 1 for Algorithms topic 1
// Angelika Mader - April 2020

// Dots are created by mouse click

DotManager dots; 

void setup(){
  size(500,500);
  characters = readCharacters();
  dots = new DotManager();
}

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

void draw(){
  background(0);
  dots.update();
  dots.render(); 
}

void mousePressed(){        
  dots.mousePressedEvent();
}
