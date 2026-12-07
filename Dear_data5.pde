String[] lightData; //an array that holds each row in the CSV file
String[][] data; //holds the seperated data
GraveStone[] graves; //an array of Gravestone objects

int graveCount = 0;
int selectedGrave = -1; //Stores which graveyard has been clicked
//-1 means no grave has been selected yet

void setup(){
  size (1500, 1500);
  lightData = loadStrings("valorant.csv"); 
  data = new String[lightData.length][10]; 
  //Loop through each line of the file - starts at 1 bc the first line is headings
  for (int i = 1; i < lightData.length; i++) {
    if (lightData[i].length() > 0){ //if the String contains more than 0 characters
      String[] dataItems = split(lightData[i], ","); //Split the line at each comma
      //Putting the seperated info in the 2D array
      for (int d = 0; d < dataItems.length; d++) {
        data[graveCount][d] = dataItems[d]; //put the info in a 2d array
      }
      graveCount++;//Counts how many matches have been loaded
      println(graveCount);
    }
  }
  
  
  graves = new GraveStone[graveCount];
  for (int i = 0; i < graveCount; i++) {
    // % 10 - which column it belongs in (there are 10 columns and rows)
    // /10 - which row it belongs in
     float xpos = 75 + (i % 10) * 145; // * 145 allows no overlap
     float ypos = 60 + (i/10) * 75;
     graves[i] = new GraveStone(
     int(data[i][1]), int(data[i][2]), 
     int(data[i][3]), int(data[i][4]),
     data[i][5], data[i][6], data[i][7], data[i][8], data[i][9], xpos, ypos);
  }

  
}

void draw(){
  background(35, 42, 35);
  for(int i = 0; i < graveCount; i++) {
     graves[i].displayCircle(); //displays the Gravestone
  }
  if(selectedGrave != -1){
    fill(255);
    textSize(30);
    text("Gravestone selected: " + selectedGrave, 50,50);
  }
  
}  

void mousePressed(){
  for(int i = 0; i < graveCount; i++){
    if(graves[i].isClicked(mouseX, mouseY)) {
      selectedGrave = i;
    }
  }
}


class GraveStone{
  //attributes
  int kills;
  int deaths;
  int assists;
  int ACS;
  String Result;
  String Agents;
  String teamRank;
  String opponentRank;
  String myRank;
  float x;
  float y;
  
  
  
  //Constructor
  GraveStone(int k, int d, int as, int score, 
  String r, String ag, String TR, String OR, String MR, float xpos, float ypos) {
  
    kills = k;
    deaths = d;
    assists = as;
    ACS = score;
    Result = r;
    Agents = ag;
    teamRank = TR;
    opponentRank = OR;
    myRank = MR;
    x = xpos;
    y = ypos;
  
  
  }
  
  //draws small circles - makes up for the bird's eye view
  void displayCircle(){
   // println("Result: " + Result); //Checking if the result is correct
    if (Result.equals("Won")){
      fill(60,150,70); //Green floor if I have won
    }
    else{
      fill(170,60,60); //Red floor if I have lost
    }
    
    stroke(0);
    ellipse(x,y,60,60);
    
    //Drawing a gravestone
    fill(agentColour());
    noStroke();
    ellipse(x,y-7,14,14);
    rect(x-7, y-7, 14, 19);
    
    //Draw the flowers
    displayFlower(x-18, y-5); //Calls a function
    displayFlower(x+18, y-5);
    displayFlower(x,y+19);
  }
  
  void displayFlower(float flowerX, float flowerY){
    noStroke();
    fill(255,130,180);
    
    ellipse(flowerX, flowerY-3, 5, 5);
    ellipse(flowerX, flowerY+3, 5, 5);
    ellipse(flowerX - 3, flowerY, 5, 5);
    ellipse(flowerX + 3, flowerY, 5, 5);
    
    fill(255,220,50);
    ellipse(flowerX, flowerY, 3, 3);
  }
 
  boolean isClicked(float mx, float my){
    return mx > x -10 && mx < x + 10 && my> y -15 && my < y +13;
  } // checks if the mouse is on the gravestone
  
  //a function to return a colour
  color agentColour(){
    if(Agents.equals("Skye")){
      return color(80,180,90);
    }
    else if (Agents.equals("Omen")){
      return color(40,50,120);
    }
    else if (Agents.equals("Raze")){
      return color(255, 120, 30);
    }
    else if (Agents.equals("Phoenix")){
      return color(255,70,40);
    }
    else if (Agents.equals("Sage")){
      return color(100,220,200);
    }
    else if (Agents == "Clove"){
      return color(180,100,220);
    }
    else if (Agents == "Reyna"){
       return color(200,40,120);
    }
    else if (Agents.equals("Vyse")){
      return color(170,180,190);
    }
    else if (Agents.equals("Cypher")){
      return color(190,160,110);    
    }
    else if (Agents.equals("Gekko")){
      return color(160,220,70);
    }
    else if (Agents.equals("Miks")){
      return color(70,140,220);
    }
    else if (Agents.equals("Killjoy")){
      return color(240,210,60);
    }
    else if (Agents.equals("Kayo")){
      return color(90,130,160);
    }
    else if (Agents.equals("Iso")){
       return color(110,70,180);
    }
    else {
      return color(150,150,150);
    }
  }

}
