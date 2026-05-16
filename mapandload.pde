//where the map is made each level
void drawMap() {
  for (int x = 0; x < Xlength-1; x++) {
    for (int y = 0; y < Ylength-1; y++) {
      blocks[x][y].drawBlock();
    }
  }
}
//where the initial block array is created and assigns blocks a character and function related to it
void makeMapArray(String input) {
  blocks = new block[Xlength][Ylength];
  int i = 0;
  for (int y = 0; y < Ylength-1; y++)
    for (int x = 0; x < Xlength-1; x++)
      blocks[x][y] = new block(x, y, input.charAt(i++));
  restart();
}
//given the score what level should load?
String chooseMap(int level) {
  if(level == 0) {
    return mapString1;
  } else if(level == 1){
    return mapString2;
  } else if(level == 2){
    return mapString3;
  }else if(level == 3){
    return mapString4;
  }else{
    return mapString5;
  }
}