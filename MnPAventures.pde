//an extensive amount of global variables
block[][] blocks;
boolean loaded = false;
PFont dialogInput;
PFont arialNarrow;
int currentScore;
String playerName;
String playerName1;
String playerName2;
String playerName3;
boolean gameSaved = false;
boolean mainMenu = true;
boolean loadMenu = false;
boolean game = false;
boolean saveMenu = false;
boolean newPlayer = false;
String[] file1;
String[] file2;
String[] file3;
int saveFile;
int loadFile;
String sCurrentScore;
String[] aCurrentScore = new String[12];
String[] loadScore1;
String[] loadScore2;
String[] loadScore3;
String[] aLoadScore;
String myText = "Player Name";
boolean[] selectFile = new boolean[3];
boolean pause;
int Xlength = 81;
int Ylength = 17;
char[][] map = new char[Xlength][Ylength];
float dimension = 50;
PImage hand;
PImage laser;
PImage cannonball;
PImage fire;
PImage bg;
PImage mb;
PImage me;
PImage qm;
PImage lb;
PImage ib;
PImage gb;
PImage cb;
PImage ab;
PImage sb;
PImage wb;
PImage glb;
PImage swb;
PImage wib;
PImage bowser;
PImage chicken;
PImage shieldball;
PImage knight;
PImage[] machosprites;
PImage[] pipsprites;
PImage title;
int screenx = 1;
int screeny = 1;
float oldX = screenx;
float oldY = screeny;
boolean instruction = false;
int[] collectibles = new int[10];
// half a pixel per frame gravity.
float gravity = .5;
// Y coordinate of ground for collision
float ground = 700;
//example images, to be changed
PImage machoPic, pipPic;
ArrayList<EnemyObject> enemies;
ArrayList<HeroObject> players;
ArrayList<Projectile> projectiles;
float screenoffset;
float pxstart, pystart, mxstart, mystart;
import ddf.minim.*;

AudioPlayer player, song;
AudioPlayer player1, punch;
AudioPlayer player2, jump;
AudioPlayer player3, shoot;
AudioPlayer player4, die;
Minim minim;

//hero objects
HeroObject Macho, Pip;
EnemyObject frog;

//setting up the majority of those global variables
void setup() {
  //global
  size(800, 800);
  strokeWeight(.2);
  frameRate(60);
  smooth();
  //save data
  loadScore1 = loadStrings("savefile1.txt");
  loadScore2 = loadStrings("savefile2.txt");
  loadScore3 = loadStrings("savefile3.txt");
  playerName1 = loadScore1[0];
  playerName2 = loadScore2[0];
  playerName3 = loadScore3[0];
  //player data, enemy stuff, projectile stuff
  enemies = new ArrayList<EnemyObject>();
  players = new ArrayList<HeroObject>();
  projectiles = new ArrayList<Projectile>();
  //standing, walking, jumping, attacking, dead
  machosprites = new PImage[5];
  machosprites[0] = loadImage("machostand.png");
  machosprites[1] = loadImage("machowalk4.png");
  machosprites[2] = loadImage("machojump.png");
  machosprites[3] = loadImage("machoattack3.png");
  machosprites[4] = loadImage("machodie.png");
  pipsprites = new PImage[5];
  pipsprites[0] = loadImage("pipstand.png");
  pipsprites[1] = loadImage("pipwalk3.png");
  pipsprites[2] = loadImage("pipjump.png");
  pipsprites[3] = loadImage("pipattack.png");
  pipsprites[4] = loadImage("pipdie.png");
  // x position, jump height, walk speed, later add string name(eventually will control an entire set of animation), size x, size y
  //Macho = new HeroObject(mxstart, mystart, 10, 6, "Macho", machosprites, (int) (dimension*.6), (int) (dimension*.8));
  //Pip = new HeroObject(pxstart, pystart, 14, 6.5, "Pip", pipsprites, (int) (dimension*.5), (int) (dimension*.6));
  players.add((HeroObject) Macho);
  players.add((HeroObject) Pip);
  //map imagery
  blocks = new block[Xlength][Ylength];
  fire = loadImage("fire.png");
  swb = loadImage("switch.png");
  swb.resize((int)dimension, (int)dimension);
  wb = loadImage("rainbowblock.png");
  wb.resize((int)dimension, (int)dimension);
  cb = loadImage("skull.png");
  cb.resize((int)dimension, (int)dimension);
  cannonball = loadImage("cannonball.png");
  hand = loadImage("hand.png");
  laser = loadImage("lasergreen.png");
  ab = loadImage("glassblock.png");
  ab.resize((int)dimension, (int)dimension);
  bg = loadImage("background 4.jpg");
  bg.resize(800, 800);
  me = loadImage("machoend.png");
  me.resize((int)dimension, (int)dimension);
  mb = loadImage("mario block.png");
  mb.resize((int)dimension, (int)dimension);
  qm = loadImage("mario-.jpg");
  qm.resize((int)dimension, (int)dimension);
  lb = loadImage("lava.jpg");
  lb.resize((int)dimension, (int)dimension);
  ib = loadImage("iceblock.jpg");
  ib.resize((int)dimension, (int)dimension);
  gb = loadImage("goldblock.png");
  gb.resize((int)dimension, (int)dimension);
  glb = loadImage("glassblock.png");
  glb.resize((int)dimension, (int)dimension);
  wib = loadImage("wind.png");
  wib.resize((int)dimension, (int)dimension);
  bowser = loadImage("bowser.png");
  chicken = loadImage("chicken.png");
  shieldball = loadImage("shield.png");
  knight = loadImage("knight.png");

  dialogInput = loadFont("DialogInput.italic-48.vlw");
  arialNarrow = loadFont("ArialNarrow-Bold-32.vlw");
  title = loadImage("background3.jpg");
  title.resize(800, 800);
  //music
  minim = new Minim(this);
  song = minim.loadFile("sawsquarenoise_-_11_-_OST_11_Where_Am_I_.mp3");
  punch = minim.loadFile("punch.wav");
  jump = minim.loadFile("jump.wav");
  shoot = minim.loadFile("shoot.wav");
  die = minim.loadFile("die.mp3");

  //other
  rectMode(CORNERS);
  textAlign(CENTER);
  textSize(30);
  fill(0);
  screenoffset = 0;
}
//inputs based on where player position should start in each level
void restart() {
  if (enemies.size() != 0) {
    EnemyObject bad;
    for (int i = 0; i < enemies.size(); i ++) {
      bad = (EnemyObject) enemies.get(i);
      if (bad.name  != "Chick") {
        enemies.remove(i);
      }
    }
  }
  players = new ArrayList<HeroObject>();
  // x position, y position, jump height, walk speed, later add string name(eventually will control an entire set of animation), size x, size y
  Macho = new HeroObject(mxstart, mystart, 10, 6, "Macho", machosprites, (int) (dimension*.6), (int) (dimension*.8));
  Pip = new HeroObject(pxstart, pystart, 14, 6.5, "Pip", pipsprites, (int) (dimension*.5), (int) (dimension*.6));
  players.add((HeroObject) Macho);
  players.add((HeroObject) Pip);
  screenoffset = 0;
}
//depends on the screen that should be displayed, a series of booleans keeps track of this
void draw() {
  background(255);
  if (saveMenu) {
    sCurrentScore = str(currentScore);
    for (int i = 0; i < 10; i++) {
      aCurrentScore[i + 2] =  str (collectibles[i]);
    }
    aCurrentScore[1] = sCurrentScore;
    aCurrentScore[0] = playerName;
    save();
  } else if (mainMenu) {
    fill(255);
    //song.play();
    song.loop();
    background(title);
    menu();
  } else if (instruction) {
    instructionScreen();
  } else if (pause) {
    pauseMenu();
  } else if (loadMenu) {
    background(0);
    textFont(arialNarrow);
    fill(0);
    load();
  } else if (game) {
    if (loaded == false) {
      String level = chooseMap(currentScore);
      makeMapArray(level);
      loaded = true;
      restart();
    }
    background(bg);
    pushMatrix();
    int oldWeight = 100;
    int newWeight = 10;
    oldX = (oldX * oldWeight + screenoffset * newWeight) /
      (oldWeight + newWeight);
    oldY = (oldY * oldWeight + screeny * newWeight) /
      (oldWeight + newWeight);

    translate(oldX, oldY);
    stroke(0);
    drawMap();

    //machoman
    Macho.update();
    //pipsqueak
    Pip.update();
    //enemies
    if (enemies.size() != 0) {
      EnemyObject bad;
      for (int i = 0; i < enemies.size(); i ++) {
        bad = (EnemyObject) enemies.get(i);
        if (bad.dead) {
          enemies.remove(i);
        } else {
          bad.update();
        }
      }
    }
    //projectiles
    if (projectiles.size() != 0) {
      Projectile bullet;
      for (int i = 0; i < projectiles.size(); i ++) {
        bullet = (Projectile) projectiles.get(i);
        if (bullet.done) {
          projectiles.remove(i);
        } else {
          bullet.drawProjectile();
        }
      }
    }
    if (Pip.dead || Macho.dead) {
      restart();
    } 
    if ( Pip.complete && Macho.complete) {
      currentScore++;
      loaded = false;
      game = false;
      saveMenu = true;
    }
    popMatrix();
    collisionCheck();
    screenoffset = -(((Macho.posx() + Pip.posx())/2))+((mxstart+pxstart)/1.3);
  } else if (newPlayer) {
    textFont(arialNarrow);
    nameMenu();
  }
}

//player controls
void keyPressed() {
  if (newPlayer) {
    if (keyCode == BACKSPACE) {
      if (myText.length() > 0) {
        myText = myText.substring(0, myText.length()-1);
      }
    } else if (keyCode == DELETE) {
      myText = "";
    } else if (keyCode != SHIFT && keyCode != CONTROL && keyCode != ALT) {
      myText = myText + key;
    }
  } else if (game) {
    //W or Up == jump, A or LEFT == left, D or RIGHT == right, S or DOWN == action or crouch, will add later
    if (key == 'd' || key == 'D') {
      Macho.right = 1;
      Macho.direction = 1;
    } 
    if (key == 'a' || key == 'A') {
      Macho.left = -1;
      Macho.direction = -1;
    } 
    if (key == 'w' || key == 'W') {
      Macho.up = -1;
    } 
    if (key == 's' || key == 'S') {
      Macho.down = 1;
      Macho.action = true;
    } 
    if (key == ' ') {
      Macho.attacking = true;
    } 
    if (keyCode == RIGHT) {
      Pip.right = 1;
      Pip.direction = 1;
    } 
    if (keyCode == LEFT) {
      Pip.left = -1;
      Pip.direction = -1;
    } 
    if (keyCode == UP) {
      Pip.up = -1;
    } 
    if (keyCode == DOWN) {
      Pip.down = 1;
      Pip.action = true;
    } 
    if (keyCode == ENTER) {

      Pip.attacking = true;
    }
    if (keyCode == 'm' || keyCode == 'M') {
      game = false;
      saveMenu = true;
    }
    if (keyCode == 'p' || keyCode == 'P') {
      saveFrame("screenshot");
      game = false;
      pause = true;
    }
  }
}
//player releases
void keyReleased() {
  if (game) {
    if (key == 'd' || key == 'D') {
      Macho.right = 0;
    } 
    if (key == 'a' || key == 'A') {
      Macho.left = 0;
    } 
    if (key == 'w' || key == 'W') {
      Macho.up = 0;
      jump.play();
      jump.rewind();
    } 
    if (key == 's' || key == 'S') {
      Macho.down = 0;
      Macho.action = false;
    } 
    if (key == ' ') {
      punch.play();
      Macho.attack();
      punch.rewind();
      Macho.attacking = false;
    } 
    if (keyCode == RIGHT) {
      Pip.right = 0;
    } 
    if (keyCode == LEFT) {
      Pip.left = 0;
    } 
    if (keyCode == UP) {
      Pip.up = 0;
    } 
    if (keyCode == DOWN) {
      Pip.down = 0;
      Pip.action = false;
    } 
    if (keyCode == ENTER) {
      shoot.play();
      Pip.attack();
      shoot.rewind();
      Pip.attacking = false;
    }
  }
}
//specifically for menu screens
void mousePressed() {
  if (instruction) {
    if (mouseX > width / 1.2 - 40 && mouseX < width / 1.2 + 40 &&
      mouseY > height / 1.2 - 20 && mouseY < height / 1.2) {
      instruction = false;
      pause = true;
    }
  }
  if (pause) {
    if (mouseX > width / 2 - 60 && mouseX < width / 2 + 60 &&
      mouseY > height / 2 + 10 && mouseY < height / 2 + 30) {
      pause = false;
      mainMenu = true;
    } else if (mouseX > width / 2 - 70 && mouseX < width / 2 + 70 &&
      mouseY > height / 2 - 40 && mouseY < height / 2 - 20) {
      pause = false;
      instruction = true;
    } else if (mouseX > width / 2 - 85 && mouseX < width / 2 + 85 &&
      mouseY > height / 2 + 60 && mouseY < height / 2 + 80) {
      pause = false;
      game = true;
    }
  }
  if (mainMenu) {
    if (mouseX > width / 2 - 140 && mouseX < width / 2 + 140 
      && mouseY > height / 2 - 25 && mouseY < height / 2) {
      mainMenu = false;
      newPlayer = true;
    } else if (mouseX> width / 2 - 140 && mouseX < width / 2 + 140 
      && mouseY > height / 1.66 - 25 && mouseY < height / 1.66) {
      mainMenu = false;
      loadMenu = true;
    }
  }
  if (saveMenu) {
    if (mouseX > 100 && mouseX < 250 && mouseY > 200 && mouseY < 450) {
      saveFile = 1;
    } else if (mouseX > 325 && mouseX < 475 && mouseY > 200 && mouseY < 450) {
      saveFile = 2;
    } else if (mouseX > 550 && mouseX < 700 && mouseY > 200 && mouseY < 450) {
      saveFile = 3;
    } else if (mouseX > width / 1.2 - 40 && mouseX < width / 1.2 + 40
      && mouseY > height / 1.2 - 20 && mouseY < height / 1.2) {
      if (saveFile == 1) {
        saveStrings("savefile1.txt", aCurrentScore);
      } else if (saveFile == 2) {
        saveStrings("savefile2.txt", aCurrentScore);
      } else if (saveFile == 3) {
        saveStrings("savefile3.txt", aCurrentScore);
      }
      saveMenu = false;
      game = true;
    }
  }
  if (loadMenu) {
    if (mouseX > 100 && mouseX < 250 && mouseY > 200 && mouseY < 450) {
      loadFile = 1;
    } else if (mouseX > 325 && mouseX < 475 && mouseY > 200 && mouseY < 450) {
      loadFile = 2;
    } else if (mouseX > 550 && mouseX < 700 && mouseY > 200 && mouseY < 450) {
      loadFile = 3;
    } else if (mouseX > width / 1.2 - 70 && mouseX < width / 1.2 + 70
      && mouseY > height / 1.2 - 20 && mouseY < height / 1.2) {
      if (loadFile == 1) {
        playerName = playerName1;
        int[] intLoadScore = int(loadScore1);
        currentScore = intLoadScore[1];
        for (int i = 0; i < 10; i++) {
          collectibles[i] = intLoadScore[i + 2];
        }
      } else if (loadFile == 2) {
        playerName = playerName2;
        int[] intLoadScore = int(loadScore2);
        currentScore = intLoadScore[1];
        for (int i = 0; i < 10; i ++) {
          collectibles[i] = intLoadScore[i + 2];
        }
      } else if (loadFile == 3) {
        playerName = playerName3;
        int[] intLoadScore = int(loadScore3);
        currentScore = intLoadScore[1];
        for (int i = 0; i < 10; i ++) {
          collectibles[i] = intLoadScore[i + 2];
        }
      }
      loadMenu = false;
      game = true;
    }
  }
  if (newPlayer) {
    if (mouseX > width / 1.25 - 120 && mouseX < width / 1.25 + 120
      && mouseY > height / 1.25 - 20 && mouseY < height / 1.25) {
      playerName = myText;
      newPlayer = false;
      game = true;
      currentScore = 0;
    }
  }
}