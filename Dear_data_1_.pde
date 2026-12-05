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
  GraveStone(int k, int d, int as, int score, String r, String ag, String TR, String OR, String MR, xpos, ypos) {
  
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
