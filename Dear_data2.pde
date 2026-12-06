String[] lightData; //an array that holds each row in the CSV file
String[][] data; //holds the seperated data
GraveStone[] graves; //an array of Gravestone objects

int graveCount = 0;

void setup(){
  size (1500, 1200);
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
    }
  }
  
  
  graves = new GraveStone[graveCount];
  for (int i = 0; i < graveCount; i++) {
    // % 10 - which column it belongs in (there are 10 columns and rows)
    // /10 - which row it belongs in
     float xpos = 75 + (i % 10) * 145; // * 145 allows no overlap
     float ypos = 105 + (i/10) * 108;
     graves[i] = new GraveStone(
     int(data[i][1]), int(data[i][2]), 
     int(data[i][3]), int(data[i][4]),
     data[i][5], data[i][6], data[i][7], data[i][8], data[i][9], xpos, ypos);
  }

  
}

void draw(){
  background(35, 42, 35);
  for(int i = 0; i < graveCount; i++) {
     graves[i].display(); //displays the Gravestone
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

}  
