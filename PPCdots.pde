// the pink Dot example from module 1 for Algorithms topic 1
// Angelika Mader - April 2020
// Altered by Ravi Schreur s3898377 and Taeke Oldenbeuving s3881830
// click to generate a letter or word, press space to switch between modes, press c to clear the screen
LetterManager letters;
WordManager words;
boolean letter;

void setup() {
  fullScreen();
  size(500, 500);
  characters = readCharacters();
  letters = new LetterManager();
  words = new WordManager();
  noStroke();
}

void draw() {
  background(0);
  if (letter) {
    letters.update();
    letters.render();
  } else {
    words.update();
    words.render();
  }
}

void mousePressed() {
  if (letter) {
    letters.mousePressedEvent();
  } else {
    words.mousePressedEvent();
  }
}
void keyPressed() {
  if (key == ' ') {
    letter = !letter;
  }
  if (key == 'c') {
    if (!letter) {
      words.clear();
    } else {
      letters.clear();
    }
  }
}
