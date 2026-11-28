

ArrayList<PVector> Tubes_pos = new ArrayList<PVector>();


float bird_yPos = 300;
float gravity = 2;
int game_active = 1;
int tube_size = 40;
int game_start = 1;





void setup(){
    size(1000,750);
    frameRate(60);
    surface.setTitle("Flappy bird");    
    frameRate(60);




}


void draw_things(){
    background(140,216,255);
    fill(127,0,0);
    circle(200, bird_yPos,30);
    // println(bird_yPos);
    fill(73,124,28);
    for(PVector tube : Tubes_pos){
        rect(tube.x,tube.y,tube_size,500);
        rect(tube.x,tube.y+ 700,tube_size,500);
        

    }





}


void game_logic(){
    if (game_active == 0){
        return;
    }


    bird_yPos = bird_yPos + gravity;
    gravity = gravity + 0.5;
    
    if (game_start == 1){
        PVector new_tube1 = new PVector();
        new_tube1.x = random(width + 10 , width + 20);
        new_tube1.y = random(-300,-20);
        Tubes_pos.add(new_tube1);

        PVector new_tube2 = new PVector();
        new_tube2.x = random(width + 400 , width + 420);
        new_tube2.y = random(-300,-20);
        Tubes_pos.add(new_tube2);

        PVector new_tube3 = new PVector();
        new_tube3.x = random(width + 800 , width + 820);
        new_tube3.y = random(-300,-20);
        Tubes_pos.add(new_tube3);
        game_start = 0;

    }



    int i = 0;

    while (i < Tubes_pos.size()){
        Tubes_pos.get(i).x = Tubes_pos.get(i).x - 5; 

        if (Tubes_pos.get(i).x < -tube_size - 5 ){
            Tubes_pos.remove(i);
            PVector new_tube = new PVector();
            new_tube.x = random(width + 10 , width + 20);
            new_tube.y = random(-300,-20);
            println(new_tube.y);
            Tubes_pos.add(new_tube);

        }

        i++;
    }


    for(PVector tube: Tubes_pos){
        float high1,high2;
        high1 = tube.y + 500;
        high2 = tube.y + 700;
    
        //circle(200, bird_yPos,30);
        if  (  tube.x < 200 - 15 - tube_size || tube.x > 200 + 15){
            continue;
        }
        if (bird_yPos + 15 > high2 || bird_yPos - 15 < high1){
            bird_yPos = 300;
            gravity = 2;
            game_active = 0;
            Tubes_pos.clear();
            game_start = 1;
            println('d');
            return;
        }




    }






    if (bird_yPos > height || bird_yPos < 0){
        bird_yPos = 300;
        gravity = 2;
        game_active = 0;
        Tubes_pos.clear();
        game_start = 1;
        println('d');
    }

}


void keyPressed(){
    gravity = -10;
    if (game_active == 0){
        game_active = 1;
        println("a");
    }
    



}





void draw(){

    game_logic();
    draw_things();


}
