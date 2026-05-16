void collisionCheck() {
  enemyCheck();
  projectileCheck();
}
//players and projectiles and enemies all check distances between themselves based on their position width and distance from each other
void enemyCheck() {
  EnemyObject temp;
  HeroObject hero;

  for (int i = 0; i < enemies.size(); i++) {
    temp = (EnemyObject)enemies.get(i);
    if (temp.attacking()) {
      //TODO: Add logic here
      for (int j = 0; j < players.size(); j++) {
        hero = (HeroObject)players.get(j);
        if (dist(temp.posx(), temp.posy(), hero.posx(), hero.posy()) < (temp.wid() + hero.wid())/2) {
          restart();
        }
      }
    }
  }
}
void projectileCheck() {
  Projectile bolt;
  EnemyObject bad;
  HeroObject hero;

  if (projectiles.size() != 0) {
    //run through every projectile available
    for (int i = 0; i < projectiles.size(); i ++) {
      bolt = projectiles.get(i);
      //allied shots
      if (bolt.ally) {
        if (enemies.size() != 0) {
          for (int e = 0; e < enemies.size(); e++) {
            bad = (EnemyObject)enemies.get(e);
            if (dist(bad.posx(), bad.posy(), bolt.posx(), bolt.posy()) < (bad.wid() + bolt.wid())/2) {
              bad.hit(bolt.name);
              bolt.finished();
            }
          }
        }
        
      } else {
        //enemy shots
        for (int e = 0; e < players.size(); e++) {
          hero = (HeroObject)players.get(e);
          if (dist(hero.posx(), hero.posy(), bolt.posx(), bolt.posy()) < (hero.wid() + bolt.wid())/2) {
            bolt.finished();
            hero.died();
          }
        }
      }
    }
  }
}