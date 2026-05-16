//class cutscene {
//  int scene;
//  int position;
//  cutscene(int input) {
//    scene = input;
//  }

//  void update() {
//    if (scene == 1) {
//      run1();
//    }
//    if (scene == 1) {
//      run2();
//    }
//    if (scene == 1) {
//      run3();
//    }
//    if (scene == 1) {
//      run4();
//    }
//    if (scene == 1) {
//      run5();
//    }
//    if (scene == 1) {
//      run6();
//    }
//  }

//  void run1() {
//    PImage background;
//    PImage mocho;
//    PImage pip;
//    PImage pip_standing;
//    PImage princess;
//    PImage princess_grab;
//    PImage chicken;
//    PImage chicken_grab;
//    PImage text_area;
//    PImage grass;
//    PImage speaking;
//    int position;
//    float move;
//    float move2;
//    float move_mocho;
//    float move_pip;
//    String[] text = {"Narrator: This is the story of two heros named Macho Man and Pip Squeek. An unlikely event\n caused these two " +
//      "brave men to come together for a fight of the ages.\n A fight that would test them both mentally and " +
//      "physically. And it all started with a babe at Disney world.", 
//      "Mocho: Wow them fireworks sure are amazing aren't they pip?", 
//      "Pip: I'm so bored I'm about to fall asleep.", 
//      "Mocho: Get up Pip, this is our day off and I will not have you complaining.", 
//      "Pip: The most exciting thing today was watching Mickey Mouse and\n Buzz Lightyear fight over a smoothie.", 
//      "Babe: Excuse me but are you real super heros?", 
//      "Mocho: Hubba hubba! Yes, we are real super heros. I'm Mocho-Man, the muscle of the group.", 
//      "Pip: And I'm Pip-Squeek, the brains and looks of the group.", 
//      "Mocho: If good looks were wearing clothes from the childrens section then\n by golly your a perfect 10/10.", 
//      "Babe: Wow, this is so exciting! I would love to make dinner for you both. Could you\n come over tonight?", 
//      "Pip: Well I was suppose to help rescue runaway kittens tonight but I guess I can take\n a night off for you.", 
//      "In Mocho's Head: Hmm, Pip is trying to steal this perfect babe by doing the nice boy act.\n I bet she likes the bad boys, lets see how she likes this.", 
//      "Mocho: Sure....whatever.", 
//      "In Mocho's Head: Nailed it!", 
//      "Babe: Awesome! My name is Chlem by the way. I can meet you guys after I get off work at the video game store.", 
//      "Pip: Wait, you work at a video game store?", 
//      "Chlem: Yeah, I love working there! I'm actually a huge gamer.", 
//      "Narrator: Now you can't tell but this news is such a shock to our heros they instantly\n become frozen with excitment.", 
//      "Chlem: Umm, hello are you guys okay?", 
//      "Mysterious Stranger: Now is our chance, get the girl!", 
//      "Swoll Chicken: I have her lets set the trap!", 
//      "Pip: Umm Mocho, did our girl just get kidnapped by a buff chicken?", 
//      "Mocho: Yes....it sure does seem like that huh?", 
//      "Pip: You didn't slip in another one of your Narnia pills into my drink again did you?", 
//      "Mocho: Nope, and you know me I always tell.", 
//      "Pip: Well then, I guess its time to save the damsel in distress from a giant chicken.", 
//      "Mocho: I guess so, lets move out!", 
//      "Narrator: Now some of you may be asking right now 'Why didn't they just kill them while frozen?'\n and well the simplest answer to that is there is no story if our heros die.", 
//      "Narrator: This early..."};

//    background(background);
//    image(grass, 0, 640, 800, 40);
//    image(text_area, 0, 680, 800, 130);
//    if (position < 27) {
//      image(mocho, 120, 570);
//    }
//    if (position <= 5) {
//      image(pip, 180, 620);
//    }
//    if (position > 5 && position < 27) {
//      image(pip_standing, 180, 600);
//    }
//    if (position > 4 && position < 20) {
//      if (move > 380)
//        move-=3;
//      image(princess, move, 580);
//    }

//    if (position == 19) {
//      if (move2 < 370) 
//        move2+=3;
//      image(chicken, move2, 580);
//    }

//    if (position == 20) {
//      if (move2 < 800) 
//        move2+=3;
//      image(princess_grab, move2, 580);
//      image(chicken_grab, move2, 580);
//      image(speaking, move2, 540, 40, 40);
//    }

//    if (position == 27) {
//      if (move_mocho < 800 && move_pip < 800) 
//        move_mocho+=3;
//      move_pip+=3;
//      image(mocho, move_mocho, 570);
//      image(pip_standing, move_pip, 600);
//    }

//    dialog();
//  }

//  void dialog() {
//    if (position == 0) {
//      textSize(14);
//      text(text[0], 10, 710);
//    }

//    if (position == 1) {
//      textSize(14);
//      text(text[1], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 2) {
//      textSize(14);
//      text(text[2], 10, 710);
//      image(speaking, 200, 560, 40, 40);
//    }

//    if (position == 3) {
//      textSize(14);
//      text(text[3], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    } 

//    if (position == 4) {
//      textSize(14);
//      text(text[4], 10, 710);
//      image(speaking, 200, 560, 40, 40);
//    } 

//    if (position == 5) {
//      textSize(14);
//      if (move == 380) {
//        image(speaking, 400, 540, 40, 40);
//        text(text[5], 10, 710);
//      }
//    }

//    if (position == 6) {
//      textSize(14);
//      text(text[6], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 7) {
//      textSize(14);
//      text(text[7], 10, 710);
//      image(speaking, 200, 560, 40, 40);
//    }

//    if (position == 8) {
//      textSize(14);
//      text(text[8], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 9) {
//      textSize(14);
//      image(speaking, 400, 540, 40, 40);
//      text(text[9], 10, 710);
//    }

//    if (position == 10) {
//      textSize(14);
//      text(text[10], 10, 710);
//      image(speaking, 200, 560, 40, 40);
//    }

//    if (position == 11) {
//      textSize(14);
//      text(text[11], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 12) {
//      textSize(14);
//      text(text[12], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 13) {
//      textSize(14);
//      text(text[13], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 14) {
//      textSize(14);
//      image(speaking, 400, 540, 40, 40);
//      text(text[14], 10, 710);
//    }

//    if (position == 15) {
//      textSize(14);
//      text(text[15], 10, 710);
//      image(speaking, 200, 560, 40, 40);
//    }

//    if (position == 16) {
//      textSize(14);
//      image(speaking, 400, 540, 40, 40);
//      text(text[16], 10, 710);
//    }

//    if (position == 17) {
//      textSize(14);
//      text(text[17], 10, 710);
//    }

//    if (position == 18) {
//      textSize(14);
//      image(speaking, 400, 540, 40, 40);
//      text(text[18], 10, 710);
//    }

//    if (position == 19) {
//      textSize(14);
//      image(speaking, 20, 540, 40, 40);
//      text(text[19], 10, 710);
//    }

//    if (position == 20) {
//      textSize(14);
//      text(text[20], 10, 710);
//    }

//    if (position == 21) {
//      textSize(14);
//      text(text[21], 10, 710);
//      image(speaking, 200, 560, 40, 40);
//    }

//    if (position == 22) {
//      textSize(14);
//      text(text[22], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 23) {
//      textSize(14);
//      text(text[23], 10, 710);
//      image(speaking, 200, 560, 40, 40);
//    }

//    if (position == 24) {
//      textSize(14);
//      text(text[24], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 25) {
//      textSize(14);
//      text(text[25], 10, 710);
//      image(speaking, 200, 560, 40, 40);
//    }

//    if (position == 26) {
//      textSize(14);
//      text(text[26], 10, 710);
//      image(speaking, 140, 510, 40, 40);
//    }

//    if (position == 27) {
//      textSize(14);
//      text(text[27], 10, 710);
//    }

//    if (position == 28) {
//      textSize(14);
//      text(text[28], 10, 710);
//    }
//  }
//}