class Projectile {
  PVector position, velocity, initial;
  PImage image;
  boolean done = false, ally;
  float range, sizex, sizey, direction;
  String name;

  // x position, y position, xvelo, yvelo, image, allybool, direction, range, sizex, sizey, name string
  Projectile(float x, float y, float xspeed, float yspeed, PImage me, boolean type, float d, float r, float xsize, float ysize, String mine) {
    position = new PVector(x, y);
    if (ally) {
      velocity = new PVector(xspeed, yspeed * direction);
    } else {
      velocity = new PVector(xspeed, yspeed);
    }
    initial = new PVector(position.x, position.y);
    direction = d;
    name = mine;
    image = me;
    ally = type;
    range = r;
    sizex = xsize;
    sizey = ysize;
    image.resize((int)sizex, (int)sizey);
  }
  //LAUNCH
  void drawProjectile() {
    if (!done) {
      imageMode(CENTER);
      position.add(velocity);
      int xCheck = (int) ((position.x) / dimension);
      int yCheck = (int) ((position.y)/ dimension);

      if (blocks[xCheck][yCheck] != null) {
        if (blocks[xCheck][yCheck].tangible()) {
          if (name == "Macho") {
            //breakable wall check
            if (blocks[xCheck][yCheck].mdestructible) {
              blocks[xCheck][yCheck].destroy();
            }
          } else {
            //shootable glass check
            if (blocks[xCheck][yCheck].pdestructible) {
              blocks[xCheck][yCheck].destroy();
            }
          }
          //button activation
          if (blocks[xCheck][yCheck].interactable && ally) {
            blocks[xCheck][yCheck].activate();
          }
          finished();
        }
      } else {
        finished();
      }
    } else {
      finished();
    }
    if (dist(position.x, position.y, initial.x, initial.y) > range) {
      finished();
    }
    pushMatrix();
    scale(direction, 1);
    image(image, position.x * direction, position.y);
    popMatrix();
  }
  //returns variables
  void finished() {
    done = true;
  }
  float posx() {
    return position.x;
  }
  float posy() {
    return position.y;
  }
  float wid() {
    return sizex;
  }
}
//dont want anything within a class to access the arrays directly
// x position, y position, xvelo, yvelo, image, allybool, direction, range, sizex, sizey, name string
void projectileFire(float x, float y, float xspeed, float yspeed, PImage name, boolean type, float d, float r, float sizex, float sizey, String me) {
  projectiles.add(new Projectile(x, y, xspeed, yspeed, name, type, d, r, sizex, sizey, me));
}