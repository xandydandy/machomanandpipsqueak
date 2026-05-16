class HeroObject {
  boolean jumping = true, attacking = false, action = false, dead = false, walking = false, still = true, onice, inWind, complete = false;
  PImage[] image;
  PVector position, velocity, nextPosition;
  float direction, jumpSpeed, walkSpeed, left, right, up, down, forward, rear, top, floor, myHeight, myWidth;
  String name;
  //right = direction = 1, which is default
  HeroObject(float x, float y, float jump, float walk, String myname, PImage[] me, int sizex, int sizey) {
    position = new PVector(x, y);
    direction = 1;
    velocity = new PVector(0, 0);
    velocity.limit(jump * 1.4);
    jumpSpeed = jump;
    walkSpeed = walk;
    name = myname;
    image = me;
    myHeight = sizex;
    myWidth = sizey;
    jumping = true;
    floor = ground;
    for (int i = 0; i < image.length; i++) {
      image[i].resize(sizex, sizey);
    }
  }

  void update() {
    // gravity only a factor if above ground
    if (jumping) {
      velocity.y += gravity;
    } else {
      velocity.y = 0;
      jumping = false;
      still = true;
    }
    // jump if on floor only
    if (!jumping && up != 0) {
      jump.play();
      velocity.y = - jumpSpeed;
      jump.rewind();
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
    image(myImage(), position.x * direction, position.y);
    popMatrix();
  }
  //checks the four corners around the players position and has a series of logic that will play out depending on what sides of the player collide with walls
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
    //are they dead?
    if (blocks[leftTopX][leftTopY].type() == 'D' || blocks[rightTopX][rightTopY].type() == 'D' ||
      blocks[leftBottomX][leftBottomY].type() == 'D' || blocks[rightBottomX][rightBottomY].type() == 'D') {
      this.died();
    }// on ice?
    if (blocks[leftBottomX][leftBottomY].type() == 'I' || blocks[rightBottomX][rightBottomY].type() == 'I') {
      onice = true;
    } else {
      onice = false;
    }//in wind?
    if (blocks[leftTopX][leftTopY].type() == 'W' || blocks[rightTopX][rightTopY].type() == 'W' ||
      blocks[leftBottomX][leftBottomY].type() == 'W' || blocks[rightBottomX][rightBottomY].type() == 'W') {
      inWind = true;
    } else {
      inWind = false;
    }//beat the level
    if (blocks[leftBottomX][leftBottomY].type() == name.charAt(0)) {
      complete = true;
    } else {
      complete = false;
    }
    //actual checkers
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
        still = true;
      } else {
        walking = true;
        jumping = false;
        still = false;
      }
    } else {
      //other conditions
      if (velocity.x < 0) {
        if (!leftTop && !leftBot) {
          position.x = nextPosition.x;
          walking = true;
          jumping = false;
        }
      } else {
        if (!rightTop && !rightBot) {
          position.x = nextPosition.x;
          walking = true;
          jumping = false;
        }
      }
    }
    if (velocity.y < 0) {
      if (!leftTop && !rightTop) {
        position.y = nextPosition.y;
        jumping = true;
        walking = false;
        still = false;
      } else {
        velocity.y = 0;
      }
    } else {
      if (!leftBot && !rightBot) {
        position.y = nextPosition.y;
        jumping = true;
        walking = false;
      } else {
        jumping = false;
        walking = true;
        velocity.y = 0;
      }
    }
  }
  //environmental effects
  PVector worldEffects() {
    PVector value = new PVector(0, 0);
    float i = direction;
    //x stuff
    if (onice) {
      value.x = 4 * direction;
    } 
    if (jumping && velocity.x != 0) {
      value.x += -direction;
    }
    value.x *= i;
    //y stuff
    if (inWind) {
      value.y -= (gravity * 1.6);
    }
    return value;
  }
  //lol you died
  void died() {
    die.play();
    die.rewind();
    dead = true;
  }
  //function to fire the projectile depending on the kind of enemy
  void attack() {
    // x position, y position, xvelo, yvelo, image, allybool, direction, range, sizex, sizey, name string
    attacking = true;
    if (name == "Macho") {
      float value = 0;
      if (up != 0) {
        value = -10;
      } else if (down != 0) {
        value = 10;
      }
      projectileFire(position.x+(myHeight/4*direction), position.y, 10 * direction, value, hand, true, direction, 20, 25, 25, name);
    } else {
      float value = 0;
      if (up != 0) {
        value = 10;
      } else if (down != 0) {
        value = -10;
      }
      projectileFire(position.x+(myHeight/2*direction), position.y, 10 * direction, value * -direction, laser, true, direction, 400, 15, 15, name);
    }
  }
  //array for imagery
  PImage myImage() {
    //standing, walking, jumping, attacking, dead
    PImage value = image[1];
    //if (walking) {
    //  value = image[1];
    //} else if (jumping) {
    //   value = image[2];
    if (attacking) 
      value = image[3];
    if (dead)
      value = image[4];
    //}
    return value;
  }
  //external access variables
  boolean attacking() {
    return attacking;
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
  String name() {
    return name;
  }
}