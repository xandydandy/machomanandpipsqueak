//save menu
void save() {
  background(0);
  fill(255);
  strokeWeight(2.5);
  text("Saved Games", width / 2, height / 5);
  noFill();
  rectMode(CORNERS);
  if (saveFile == 1) {
    stroke(200, 100, 100);
  }
  rect(100, 200, 250, 450);
  stroke(0);
  text(playerName1, 175, 225);
  text("Save 1", 175, 500);
  if (saveFile == 2) {
    stroke(200, 100, 100);
  }
  rect(325, 200, 475, 450);
  stroke(0);
  text(playerName2, 400, 225);
  text("Save 2", 400, 500);
  if (saveFile == 3) {
    stroke(200, 100, 100);
  }
  rect(550, 200, 700, 450);
  stroke(0);
  text(playerName3, 625, 225);
  text("Save 3", 625, 500);
  text("Save Game", width / 1.2, height / 1.2);
}
//paused menu
void pauseMenu() {
  rectMode(CORNERS);
  background(loadImage("screenshot.tif"));
  fill(0);
  rect(width/2 - 200, height / 2 - 150, width / 2 + 200, height / 2 + 100);
  fill(255);
  textSize(40);
  text("Paused", width / 2, height / 2 - 100);
  textSize(30);
  text("Instructions", width / 2, height / 2 - 20);
  text("Main Menu", width / 2, height / 2 + 30 );
  text("Return to Game", width / 2, height / 2 + 80);
}
//main menu
void menu() {
  textFont(dialogInput);
  textAlign(CENTER);
  text("The Adventures of", width / 2, height / 5);
  text("MACHO-MAN and PIPSQUEAK", width / 2, height / 4);
  text("Start Game", width / 2, height / 2);
  text("Load Game", width / 2, height / 1.66);
}
//instructions menu, access with p
void instructionScreen() {
  textSize(50);
  background(0);
  rectMode(CORNERS);
  fill(255);
  text("Instructions", width / 2, height / 5);
  textSize(30);
  text("Return to Game", width / 1.2, height / 1.2);
  text("Macho Man:", 100, height / 4);
  text("Use 'WASD' to move around and Spacebar to punch", width / 2, height / 3.25);
  text("Pipsqueak:", 100, height / 2.75);
  text("Use the arrow keys to move around and Enter to shoot", width / 1.9, height / 2.4);
  text("Punch this!", 181.25, height / 1.5);
  text("Shoot this!", 331.25, height / 1.5);
  text("Macho's end", 481.25, height / 1.5);
  text("Pip's end", 631.25, height / 1.5);
  image(mb, 181.25, height / 1.7);
  image(glb, 331.25, height / 1.7);
  image(me, 481.25, height / 1.7);
  image(qm, 631.25, height / 1.7);
}
// file naming menu
void nameMenu() {
  fill(0);
  text("What is your name?", width / 2, height / 3);
  fill(150);
  text(myText, width / 2, height / 2);
  fill(0);
  text("Begin Adventure!", width / 1.25, height / 1.25);
}
//level loading menu
void load() {
  fill(255);
  strokeWeight(2.5);
  text("Saved Games", width / 2, height / 5);
  noFill();
  rectMode(CORNERS);
  if (loadFile == 1) {
    stroke(200, 100, 100);
  }
  rect(100, 200, 250, 450);
  stroke(0);
  text(playerName1, 175, 225);
  text("Save 1", 175, 500);
  if (loadFile == 2) {
    stroke(200, 100, 100);
  }
  rect(325, 200, 475, 450);
  stroke(0);
  text(playerName2, 400, 225);
  text("Save 2", 400, 500);
  if (loadFile == 3) {
    stroke(200, 100, 100);
  }
  rect(550, 200, 700, 450);
  stroke(0);
  text(playerName3, 625, 225);
  text("Save 3", 625, 500);
  text("Load Game", width / 1.2, height / 1.2);
}