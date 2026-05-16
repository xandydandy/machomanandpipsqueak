class block {
  boolean mdestructible = false, pdestructible = false, destroyed = false, interactable = false, solid = true;
  float positionX, positionY;
  char name;
  int counter = 60, x, y;
  // depending ont he character dictates what the block should do
  block(float X, float Y, char charmander) {
    //println(X + " " + Y + " " + charmander); 
    positionX = X;
    positionY = Y;
    x = (int)X;
    y = (int)Y;
    name = charmander;
    if (name == ' ' || name == 'W' || name == 'm' || name == 'E' ||
      name == 'p' || name == 'C' || name == 'F' || name == 'D') {
      solid = false;
      if (name == 'm') {
        mxstart = X*dimension;
        mystart = Y*dimension;
      } else if (name == 'p') {
        pxstart = X*dimension;
        pystart = Y*dimension;
      }
    }
    if (name == 'E') {
      launchEnemy(positionX*dimension, positionY*dimension, 10, 10, -1, "Chick", chicken, (int) (dimension * 1.3), (int) (dimension * 2));
    }
    if (name == 'B')
      mdestructible = true;
    if (name == 'S')
      pdestructible = true;
    if (name == 'o' || name == 'r')//or other characters
      interactable = true;
  }
  // X = standard
  // D = lava
  // M = machos end
  // P = pip end
  // I = ice
  // F = fireball
  // o = switch
  // O = wall
  // B = breakable
  // S = shootable
  // C = cannon
  // W = wind

  void drawBlock() {
    imageMode(CORNER);
    counter--;
    if (!destroyed) {
      if (name == 'B') {
        image(mb, (positionX * dimension), (positionY* dimension));
      } else if (name == 'P') {
        image(qm, (positionX * dimension), (positionY * dimension));
      } else if (name == 'M') {
        image(me, (positionX * dimension), (positionY * dimension));
      } else if (name == 'S') {
        image(glb, (positionX * dimension), (positionY * dimension));
      } else if (name == 'D' || name == 'F') {
        image(lb, (positionX * dimension), (positionY * dimension));
        if (name == 'F') {
          if (counter < 0) {
            // x position, y position, xvelo, yvelo, image, allybool, direction, range, sizex, sizey, name string
            //projectileFire()*4
            if (blocks[x+1][y] != null) {
              if (!blocks[x+1][y].tangible()) {
                projectileFire(positionX * dimension + dimension/2, positionY * dimension + dimension/2, 8, 0, fire, false, 1, 1000, 25, 25, str(name));
              }
            }
            if (blocks[x][y+1] != null) {
              if (!blocks[x][y+1].tangible()) {
                projectileFire(positionX * dimension + dimension/2, positionY * dimension + dimension/2, 0, 8, fire, false, 1, 1000, 25, 25, str(name));
              }
            }
            if (blocks[x-1][y] != null) {
              if (!blocks[x-1][y].tangible()) {
                projectileFire(positionX * dimension + dimension/2, positionY * dimension + dimension/2, -8, 0, fire, false, 1, 1000, 25, 25, str(name));
              }
            }
            if (blocks[x][y-1] != null) {
              if (!blocks[x][y-1].tangible()) {
                projectileFire(positionX * dimension + dimension/2, positionY * dimension + dimension/2, 0, -8, fire, false, 1, 1000, 25, 25, str(name));
              }
            }
            counter = 60;
          }
        }
      } else if (name == 'I') {
        image(ib, (positionX * dimension), (positionY * dimension));
      } else if (name == 'X') {
        image(gb, (positionX * dimension), (positionY * dimension));
      } else if (name == 'O' || name == 'R') {
        image(wb, (positionX * dimension), (positionY * dimension));
      } else if (name == 'C') {
        image(cb, (positionX * dimension), (positionY * dimension));
        if (counter < 0) {
          // x position, y position, xvelo, yvelo, image, allybool, direction, range, sizex, sizey, name string
          //projectileFire();*4
          if (blocks[x+1][y] != null) {
            if (!blocks[x+1][y].tangible()) {
              projectileFire(positionX * dimension + dimension/2, positionY * dimension + dimension/2, 8, 0, cannonball, false, 1, 1000, 25, 25, str(name));
            }
          }
          if (blocks[x][y+1] != null) {
            if (!blocks[x][y+1].tangible()) {
              projectileFire(positionX * dimension + dimension/2, positionY * dimension + dimension/2, 0, 8, cannonball, false, 1, 1000, 25, 25, str(name));
            }
          }
          if (blocks[x-1][y] != null) {
            if (!blocks[x-1][y].tangible()) {
              projectileFire(positionX * dimension + dimension/2, positionY * dimension + dimension/2, -8, 0, cannonball, false, 1, 1000, 25, 25, str(name));
            }
          }
          if (blocks[x][y-1] != null) {
            if (!blocks[x][y-1].tangible()) {
              projectileFire(positionX * dimension + dimension/2, positionY * dimension + dimension/2, 0, -8, cannonball, false, 1, 1000, 25, 25, str(name));
            }
          }
          counter = 60;
        }
      } else if (name == 'W') {
        image(wib, (positionX * dimension), (positionY * dimension));
      } else if (name == 'o' || name == 'r') {
        image(swb, (positionX * dimension), (positionY * dimension));
      }
    }
  }
//busted block
  void destroy() {
    destroyed = true;
    solid = false;
    if (name == 'D') {
      name = ' ';
    }
  }
//can be reactivated if need be
  void deactivate() {
    destroyed = !destroyed;
    solid = !solid;
  }
  //o&r switch, O&R destroyed
  void activate() {
    if (name == 'o' || name == 'r')
      for (int x = 0; x < Xlength-1; x++) {
        for (int y = 0; y < Ylength-1; y++) {
          if (blocks[x][y].type() == str(name).toUpperCase().charAt(0))
            blocks[x][y].deactivate();
        }
      }
  }
//global returns
  public boolean tangible() {
    return solid;
  }
  public char type() {
    return name;
  }
}