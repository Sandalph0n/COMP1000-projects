// READ ME !!!
// Hello, this is a graphical version of Dijkstra's algorithm, written by Vu Khoi Nguyen, using Processing.
// I used ChatGPT for knowledge support during the coding process. 
// Since I am new to coding, my logical arrangement might be a bit messy. I hope you understand.
// Enjoy :))



ArrayList<PVector> circles = new ArrayList<PVector>();   
ArrayList<edge> edges = new ArrayList<edge>();
ArrayList<edge> path_way = new ArrayList<edge>();



int normal_R = 15;
int extended_R = 40;
int phase = 1;
int highlighted_circle = -1;
int selected_circle = -1;
int first_point = -1;
int final_point = -1;
int error_annou = 0;



int gbut_pos_x, gbut_pos_y, gbut_r_w, gbut_r_h;
int dbut_pos_x, dbut_pos_y, dbut_r_w, dbut_r_h;
int sbut_pos_x, sbut_pos_y, sbut_r_w, sbut_r_h;
int rbut_pos_x, rbut_pos_y, rbut_r_w, rbut_r_h;

String annoucement = "";

public class edge{
    public int p1; // This stores the index of the starting and ending points, not the coordinates of the points.
    public int p2;  
    public double d; // Distance

    public void calculate_d(){
        this.d = dist(circles.get(this.p1).x, circles.get(this.p1).y, circles.get(this.p2).x, circles.get(this.p2).y);

    }

    public void print_info(){
        println(this.p1);
        println(this.p2);
        println(this.d);

        
    }

}

public class point_info{
    public double shortest_distance ;
    public int previous_point;
}

void setup() {
    size(1000,800);
    // Assign value to the increase button
    gbut_pos_x = 200;
    gbut_pos_y = height-80;
    gbut_r_w = 150;
    gbut_r_h = 60;
    // Assign value to the decrease button
    dbut_pos_x = 380;
    dbut_pos_y = height-80;
    dbut_r_w = 100;
    dbut_r_h = 60;
    // Assign value to the start button
    sbut_pos_x = 510;
    sbut_pos_y = height-80;
    sbut_r_w = 100;
    sbut_r_h = 60;

    // Assign value to the reset button
    rbut_pos_x = width - 120;
    rbut_pos_y = height-80;
    rbut_r_w = 100;
    rbut_r_h = 60;

}



void draw_things(){
    // Initialize a variable to hold the properties of the circle
    float x,y,cur_R;

    stroke(0);
    for(int i = 0; i < edges.size(); i++){
        int p1,p2;
        p1 = edges.get(i).p1;
        p2 = edges.get(i).p2;
        
        line(circles.get(p1).x,circles.get(p1).y,circles.get(p2).x,circles.get(p2).y);
    }
    strokeWeight(3);
    stroke(0,0,255);
    for(int i = 0; i < path_way.size(); i++){
        int p1,p2;
        p1 = path_way.get(i).p1;
        p2 = path_way.get(i).p2;
        
        line(circles.get(p1).x,circles.get(p1).y,circles.get(p2).x,circles.get(p2).y);
    }

    // This section is for drawing circles on the screen
    strokeWeight(1);
    stroke(0);

    for (int i = 0;i < circles.size();i++){
        fill(255);
        circle(circles.get(i).x,circles.get(i).y,circles.get(i).z);
        
    }




    
    // This section is used to expand the circle when the mouse pointer is hovered over it
    for(int i = 0;i < circles.size(); i++){
        x = circles.get(i).x;
        y = circles.get(i).y;
        cur_R = circles.get(i).z;
        if (dist(x,y , mouseX, mouseY) < cur_R/2){
            circles.get(i).z = extended_R;
            fill(0);
            textSize(20);
            text(str(i),x-8,y+5);
        }
        else{
            circles.get(i).z = normal_R;     
        }

        if (i == highlighted_circle || i == first_point || i == final_point){
            circles.get(i).z = extended_R;
            fill(0);
            textSize(20);
            text(str(i),x-8,y+5);
        }

    }


    // Draw the rectangle frame
    noFill();
    strokeWeight(4);
    rect(20,20,width-40,height - 200);

    // Draw the phase notification box
    rect(20, height - 80, 150, 60);
    fill(0);
    textSize(30);
    strokeWeight(2);
    text("Phase: " + str(phase) ,30, height - 40);
    text(annoucement, 20, height - 100);
    // Draw the phase increase button

    if ( !(gbut_pos_x <= mouseX && mouseX <= gbut_pos_x + gbut_r_w) || !(gbut_pos_y <= mouseY && mouseY <= gbut_pos_y + gbut_r_h) ){
        gbut_pos_x = 200;
        gbut_pos_y = height - 80;
        gbut_r_w = 150;
        gbut_r_h = 60;
    }
    else{
        gbut_pos_x = 190;
        gbut_pos_y = height - 90;
        gbut_r_w = 170;
        gbut_r_h = 80;
    }

    noFill();
    strokeWeight(4);
    rect(gbut_pos_x,gbut_pos_y,gbut_r_w,gbut_r_h);
    // Write 'increase phase'
    fill(0);
    textSize(30);
    strokeWeight(2);
    text("Continue",205, height - 40);
    // Draw the phase decrease button
    if ( !(dbut_pos_x <= mouseX && mouseX <= dbut_pos_x + dbut_r_w) || !(dbut_pos_y <= mouseY && mouseY <= dbut_pos_y + dbut_r_h) ){    
        dbut_pos_x = 380;
        dbut_pos_y = height - 80;
        dbut_r_w = 100;
        dbut_r_h = 60;
    }
    else{
        dbut_pos_x = 370;
        dbut_pos_y = height - 90;
        dbut_r_w = 120;
        dbut_r_h = 80;
    }

    noFill();
    strokeWeight(4);
    rect(dbut_pos_x,dbut_pos_y,dbut_r_w,dbut_r_h);
    // Write 'decrease phase'
    fill(0);
    textSize(30);
    strokeWeight(2);
    text("Back",385, height - 40);
    // Draw the start button
    if (!(sbut_pos_x <= mouseX && mouseX <= sbut_pos_x + sbut_r_w) || !(sbut_pos_y <= mouseY && mouseY <= sbut_pos_y + sbut_r_h) ){
        sbut_pos_x = 510;
        sbut_pos_y = height - 80;
        sbut_r_w = 100;
        sbut_r_h = 60;
    }
    else{
        sbut_pos_x = 500;
        sbut_pos_y = height - 90;
        sbut_r_w = 120;
        sbut_r_h = 80;
    }

    noFill();
    strokeWeight(4);
    rect(sbut_pos_x,sbut_pos_y,sbut_r_w,sbut_r_h);
    // Write 'start'
    fill(0);
    textSize(30);
    strokeWeight(2);
    text("Start",515, height - 40);
    // Draw the reset button

    if (!(rbut_pos_x <= mouseX && mouseX <= rbut_pos_x + rbut_r_w) || !(rbut_pos_y <= mouseY && mouseY <= rbut_pos_y + rbut_r_h) ){
        rbut_pos_x = width - 120;
        rbut_pos_y = height - 80;
        rbut_r_w = 100;
        rbut_r_h = 60;
    }
    else{
        rbut_pos_x = width - 130;
        rbut_pos_y = height - 90;
        rbut_r_w = 120;
        rbut_r_h = 80;
    }

    noFill();
    strokeWeight(4);
    rect(rbut_pos_x,rbut_pos_y,rbut_r_w,rbut_r_h);
    // Write 'reset'
    fill(0);
    textSize(30);
    strokeWeight(2);
    text("Reset",width-115, height - 40);

    
}

void mousePressed(){
    // In this part, handle the control buttons on the bottom control panel, independent of the phase.
    error_annou = 0;

    do { // I use the do-while structure here, so that if user not click on the left Mouse Button, i can break the structure
        // Check if it's a left mouse click; if not, break out immediately without checking the rest.    
        if(mouseButton != LEFT){break;} 
        
        // Check if the continue button is pressed, and execute the function
        if ((gbut_pos_x <= mouseX && mouseX <= gbut_pos_x + gbut_r_w) && (gbut_pos_y <= mouseY && mouseY <= gbut_pos_y + gbut_r_h) ){
            phase++;
            if (phase > 3) {phase = 3;};
        }

        // Check if the back button is pressed, and execute the function
        if ((dbut_pos_x <= mouseX && mouseX <= dbut_pos_x + dbut_r_w) && (dbut_pos_y <= mouseY && mouseY <= dbut_pos_y + dbut_r_h) ){
            phase--;
            if (phase < 1){phase = 1;};
            if (phase == 1){edges.clear();}
            selected_circle = -1;
            highlighted_circle = -1;
            first_point = -1;
            final_point = -1;
            path_way.clear();
            first_point = -1;
            final_point = -1;
        }
        
        // Check if the start button is pressed, and execute the function
        if ((sbut_pos_x <= mouseX && mouseX <= sbut_pos_x + sbut_r_w) && (sbut_pos_y <= mouseY && mouseY <= sbut_pos_y + sbut_r_h) ){
            if (first_point != -1 && final_point != -1){
                path_way.clear();
                dijkstra();
            }
        }

        // Check if the reset button is pressed, and execute the function
        if ((rbut_pos_x <= mouseX && mouseX <= rbut_pos_x + rbut_r_w) && (rbut_pos_y <= mouseY && mouseY <= rbut_pos_y + rbut_r_h) ){
            phase = 1 ;
            circles.clear();
            edges.clear();
            path_way.clear();
            first_point = -1;
            final_point = -1;
        }

    } while (false);

    if (!(40 <= mouseX && mouseX <= width - 40) || !(40 <= mouseY && mouseY <= height - 200) ){
        return; // Check if the mouse pointer is drawing within the square; if not, return immediately and stop drawing
    }
    // From this section onwards, each phase will handle button presses according to different logic
    switch (phase) {
        case 1:// Handle commands in phase 1: add and remove points
            

            if(mouseButton == LEFT){
                circles.add(new PVector(mouseX,mouseY,normal_R));
            }
            else if (mouseButton == RIGHT) {
                float x,y, cur_R;
                for(int i = 0; i < circles.size();i++){
                    x = circles.get(i).x;
                    y = circles.get(i).y;
                    cur_R = circles.get(i).z;
                    if (dist(x,y , mouseX, mouseY) < cur_R/2){
                        circles.remove(i);
                        break;
                    }
                }
            }
            break;
        case 2: // Handle commands in phase 2: connect the edges
            
            if(mouseButton == LEFT){
                if (selected_circle == -1){
                    int i = detect_circle();
                    selected_circle = i;
                    highlighted_circle = i;
                    
                }
                else{
                    float x,y, cur_R;
                    x = circles.get(selected_circle).x;
                    y = circles.get(selected_circle).y;
                    cur_R = circles.get(selected_circle).z;
                    if (dist(x,y , mouseX, mouseY) < cur_R/2){
                        selected_circle = -1;
                        highlighted_circle = -1;
                    }
                    else{
                        int i = detect_circle();
                        if (i == -1){return;}   
                        edge cur_e = new edge();
                        cur_e.p1 = selected_circle;
                        cur_e.p2 = i;
                        cur_e.calculate_d();
                        edges.add(cur_e);
                        selected_circle = -1;
                        highlighted_circle = -1;
                            
                    }
                }
            }
            else if(mouseButton == RIGHT){
                
                if (selected_circle != -1) {
                    int i = detect_circle();
                    if (i == -1){return;}
                    println("Deleting circles: ", selected_circle, " and ", i);
                    
                    delete_edge(selected_circle,i);
                    selected_circle = -1;
                    highlighted_circle = -1;
                            
                }


            }
               
            break;
        case 3:

            if(mouseButton == LEFT){
                if (selected_circle == -1){
                    int i = detect_circle();
                    selected_circle = i;
                    highlighted_circle = i;
                        
                }
                else{
                    int i = detect_circle();
                    if (i == selected_circle){
                        selected_circle = -1;
                        highlighted_circle = -1;
                    }
                    else{
                        first_point = selected_circle;
                        final_point = i;
                        selected_circle = -1;
                        highlighted_circle = -1;
                        
                    }
                }
                if (first_point != -1 || final_point != -1){
                    if (detect_circle() == -1){
                        first_point = -1;
                        final_point = -1;
                        selected_circle = -1;
                        highlighted_circle = -1;
                        path_way.clear();

                    }
                }
            }
            break;
    }
        
}

int detect_circle(){
    float x,y, cur_R;
    for(int i = 0; i < circles.size();i++){
        x = circles.get(i).x;
        y = circles.get(i).y;
        cur_R = circles.get(i).z;
        if (dist(x,y , mouseX, mouseY) < cur_R/2){
            return i;
        }
    }
    return -1;
}


void delete_edge(int p1, int p2){
    edge cur_line = new edge();
    for(int i = 0; i < edges.size();i++){
        cur_line = edges.get(i);
        if ((p1 == cur_line.p1 && p2 == cur_line.p2)||(p1 == cur_line.p2 && p2 == cur_line.p1 )){
            edges.remove(i);
        }
    }

}


void dijkstra(){
    
    double[][] data = new double[circles.size()][circles.size()];
    IntList queue = new IntList() ;
    point_info[] ptable = new point_info[circles.size()];
    IntList visited = new IntList();

    for(edge cur_line : edges){
        data[cur_line.p1][cur_line.p2] = cur_line.d; 
        data[cur_line.p2][cur_line.p1] = cur_line.d; 
    }
    // Initialize a point with nothing yet, to fill the table
    

    for(int i = 0; i < circles.size();i++){
        point_info prio_point = new point_info();
        prio_point.shortest_distance = Double.POSITIVE_INFINITY;
        prio_point.previous_point = -1;
        ptable[i] =  prio_point;
    }
    


    ptable[first_point].previous_point = first_point;
    ptable[first_point].shortest_distance = 0;
    queue.append(first_point);
    visited.append(first_point);

    
    int current_point;
    double path;
    while (queue.size()> 0){
        int index_to_pop = 0;
        float shortest_path = Float.POSITIVE_INFINITY;
        for( int i = 0 ; i < queue.size(); i++ ){
            if (ptable[i].shortest_distance <= shortest_path){
                index_to_pop = i;
                shortest_path = (float)ptable[i].shortest_distance;
            }

        } 
        
        
        current_point = queue.get(index_to_pop);
        queue.remove(index_to_pop);
        visited.append(current_point);

        for(int next_point = 0; next_point < circles.size();next_point++){
            if (data[current_point][next_point] == 0 ){continue;}
            path = ptable[current_point].shortest_distance + data[current_point][next_point];
            if (path < ptable[next_point].shortest_distance){
                ptable[next_point].shortest_distance = path;
                ptable[next_point].previous_point = current_point;
            }

            if (!queue.hasValue(next_point) && !visited.hasValue(next_point)){
                queue.append(next_point);
            } 

        }

    }

    current_point = final_point;

    IntList point_list = new IntList();


    while (true){
        point_list.append(current_point);
        if (ptable[current_point].previous_point == -1) {
            error_annou = 1;
            annoucement = "Can't find path from " + first_point + " to " + final_point; 
            point_list.clear();
            return;
        }

        current_point = ptable[current_point].previous_point;
        if (current_point == point_list.get(point_list.size()-1)){
            
            break;
        }

    }
    
    // for(int i = 0; i < point_list.size();i++ ){
    //     print(point_list.get(i) + " -> ");
    // }

    for (int i = 0; i < point_list.size()-1;i++){
        edge new_edge = new edge();
        new_edge.p1 = point_list.get(i);
        new_edge.p2 = point_list.get(i+1);
        path_way.add(new_edge);

    }

    // for(edge cur_e: path_way){
    //     print(cur_e.p1, cur_e.p2, "\n");
    // }


    // for(int i = 0; i < circles.size();i++){
    //     println(i," ",ptable[i].shortest_distance, " ", ptable[i].previous_point );
    // }


    // int i,j;
    // i = j = 0;
    // while (i < circles.size()){
    //     print("|");
    //     while (j < circles.size()){
    //         print(data[i][j] + " | ");
    //         j++;
    //     }
    //     print("\n");
    //     j = 0;
    //     i++;
    // }


}


void draw() {
    background(255);
    draw_things();

    if (error_annou == 0){
        if (phase == 1){
            annoucement = "Click to add some points, right click to delete.";
        }
        else if (phase == 2) {
            annoucement = "Click to connect points, or right click on the second point to delete line.";   
        }
        else if (phase == 3) {
            annoucement = "Choose starting point and destination, then press \"start\".";
        }

    }

}



