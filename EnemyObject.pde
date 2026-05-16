class EnemyObject {
  boolean jumping = true, attack, action, shield = false, attackMode = false, inWind = false, dead = false;
  PImage image;
  PVector position, velocity, nextPosition;
  float direction, jumpSpeed, walkSpeed, left, right, up, down, forward, rear, top, floor, myHeight, myWidth;
  String name, state;
  //counters
  float attackcounter = 75, spawncounter = 90, jumpcounter = 45, shieldcounter = 120;
  //posx, posy, jump, walkspeed, direction, name, image, sizex, sizey
  EnemyObject(float x, float y, float jump, float walk, float d, String me, PImage im, int sizex, int sizey) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    jumpSpeed = jump;
    walkSpeed = walk;
    direction = d;
    if (d > 0) {
      left = 0;
      right = 1;
    } else {
      left = -1;
      right = 0;
    }
    name = me;
    image = im;
    myHeight = sizey;
    myWidth = sizex;
    image.resize((int)myWidth, (int)myHeight); 
    floor = ground;
    if (name == "Chick") {
      shieldball.resize((int)myWidth, (int)myHeight); 
      shield = true;
      left = 0;
      right = 0;
    }
  }

  void update() {
    logic();
    // gravity only a factor if above ground
    // gravity only a factor if above ground
    if (jumping) {
      velocity.y += gravity;
    } else {
      velocity.y = 0;
      jumping = false;
    }
    // jump if on floor only
    if (!jumping && up != 0) {
      jump.play();
      velocity.y = - jumpSpeed;
      jump.rewind();
      jumping = true;
    }
    // Walk left and right, even if in the air they can move
    velocity.x = (walkSpeed * (left + right));
    velocity.add(worldEffects());
    // use nextPosition as a prereq to check if colliding, before actually moving him there
    //too many stuff here moving to new function
    checkStuff();
    //actually drawing here
    pushMatrix();
    scale(direction, 1);
    imageMode(CENTER);
    if (shield) {
      image(shieldball, position.x * direction, position.y);
    }
    image(image, position.x * direction, position.y);
    popMatrix();
  }
  void checkStuff() {
    nextPosition = new PVector(position.x, position.y);
    nextPosition.add(velocity);
    int leftTopX = (int) ((nextPosition.x - myWidth/2) / dimension);
    int leftTopY = (int) ((nextPosition.y - myHeight/2)/ dimension);
    int rightTopX = (int) ((nextPosition.x + myWidth/2)/ dimension);
    int rightTopY = (int) ((nextPosition.y - myHeight/2)/ dimension);
    int leftBottomX = (int) ((nextPosition.x - myWidth/2)/ dimension);
    int leftBottomY = (int) ((nextPosition.y + myHeight/2)/ dimension);
    int rightBottomX = (int) ((nextPosition.x + myWidth/2)/ dimension);
    int rightBottomY = (int) ((nextPosition.y + myHeight/2)/ dimension);
    boolean leftTop = false, rightTop = false, leftBot = false, rightBot = false;

    if (blocks[leftTopX][leftTopY].type() == 'W' || blocks[rightTopX][rightTopY].type() == 'W' ||
      blocks[leftBottomX][leftBottomY].type() == 'W' || blocks[rightBottomX][rightBottomY].type() == 'W') {
      inWind = true;
    } else {
      inWind = false;
    }
    //TODO Make Things Flow Better
    if (blocks[leftTopX][leftTopY].tangible()) {
      leftTop = true;
    } 
    if (blocks[rightTopX][rightTopY].tangible()) {
      rightTop = true;
    } 
    if (blocks[leftBottomX][leftBottomY].tangible()) {
      leftBot = true;
    } 
    if (blocks[rightBottomX][rightBottomY].tangible()) {
      rightBot = true;
    }
    //walking?
    if (!jumping && leftBot && rightBot && !leftTop && !rightTop) {
      position.x = nextPosition.x;
      if (velocity.x == 0) {
      } else {
        jumping = false;
      }
    } else {
      //other conditions
      if (velocity.x < 0) {
        if (!leftTop && !leftBot) {
          position.x = nextPosition.x;
          jumping = false;
        }
      } else {
        if (!rightTop && !rightBot) {
          position.x = nextPosition.x;
          jumping = false;
        }
      }
    }
    if (velocity.y < 0) {
      if (!leftTop && !rightTop) {
        position.y = nextPosition.y;
        jumping = true;
      } else {
        velocity.y = 0;
      }
    } else {
      if (!leftBot && !rightBot) {
        position.y = nextPosition.y;
        jumping = true;
      } else {
        jumping = false;
        velocity.y = 0;
      }
    }
  }
  // environmental effects
  PVector worldEffects() {
    PVector value = new PVector(0, 0);
    float n = 1.5;
    if (name == "Chick")
      n -= .2;
    if (inWind) {
      value.y -= (gravity * n);
    }
    return value;
  }
  //posx, posy, jump, walkspeed, direction, name, image, sizex, sizey
  //TODO finish logic, add death method for each type, including clearing lava blocks
  void logic() {
    if (name == "Chick") {
      attackcounter--;
      spawncounter--;
      jumpcounter--;
      if (attackcounter < 0) {
        attackcounter = 120;
        projectileFire(position.x, position.y, 12*direction, 0, cannonball, false, direction, 150, 25, 25, "C");
      } 
      if (spawncounter < 0) {
        spawncounter = 120;
        int i = (int) random(2);
        if (i == 0) {
          launchEnemy(position.x, position.y, 7, 8, direction, "Knight", knight, (int) (dimension * 1.5), (int) (dimension * 1));
        } else {
          launchEnemy(position.x, position.y, 18, 4.5, direction, "Bowser", bowser, (int) (dimension * 1), (int) (dimension * 1.5));
        }
      }
      if (jumpcounter < 0) {
        jumpcounter = 60;
        up = 1;
      } else {
        up = 0;
      }
      if (!shield) {
        shieldcounter--;
        if (shieldcounter < 0) {
          shield = true;
          shieldcounter = 180;
        }
      }
    } else if (name == "Knight") {
      attack = true;
      attackcounter--;
      jumpcounter--;
      spawncounter--; 
      if (attackcounter < 0) {
        attackcounter = 75;
        projectileFire(position.x, position.y, 8*direction, 0, fire, false, direction, 150, 25, 25, "F");
      }
      if (jumpcounter < 0) {
        jumpcounter = 90;
        up = 1;
      } else {
        up = 0;
      }
    } else if (name == "Bowser") {
      attack = true;
      jumpcounter--;
      attackcounter--;
      if (attackcounter < 0) {
        attackcounter = 500;
      } 
      if (jumpcounter < 0) {
        up = 1;
        jumpcounter = 90;
      } else {
        up = 0;
      }
    }
  }
  void attack() {
  }
  void action() {
  }
  //different actions take place depending on the kind of enemy
  void hit(String n) {
    if (name == "Bowser") {
      dead = true;
    }
    if (name == "Knight") {
      dead = true;
    }
    if (n == "Macho") {
      if (name == "Chick") {
        dead = true;
          this.levelClear();
        }
      }
    }
    //boss clears block on level
  void levelClear() {
    for (int x = 0; x < Xlength-1; x++) {
      for (int y = 0; y < Ylength-1; y++) {
        if (blocks[x][y].type() == 'D')
          blocks[x][y].destroy();
      }
    }
  }
  //public variables
  boolean attacking() {
    return attack;
  }
  float posx() {
    return position.x;
  }
  float posy() {
    return position.y;
  }
  float wid() {
    return myWidth;
  }
  float hie() {
    return myHeight;
  }
}
//dont want anything within a class to access the arrays directly
//posx, posy, jump, walkspeed, direction, name, image, sizex, sizey
void launchEnemy(float x, float y, float j, float w, float d, String name, PImage p, int sx, int sy) {
  enemies.add((EnemyObject) new EnemyObject(x, y, j, w, d, name, p, sx, sy));
}