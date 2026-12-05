String[] lightData; //an array that holds each row in the CSV file
String[][] data; //holds the seperated data
Gravestone[] graves; //an array of Gravestone objects

int graveCount = 0;

void setup(){
  size (1500, 1200);
  lightData = loadStrings("valorant.csv"); //Load the data from CSV file
  data = new String[lightData.length][10]; 
  //Loop through each line of the file - starts at 1 bc the first line is headings
  for (int i = 1; i < lightData.length; i++) {
    if (lightData[i].length() > 0) //if the String contains more than 0 characters
      String[] dataItems = split(lightData[i], ","); //Split the line at each comma
      //Checks that the CVS file has 10 columns
      if(dataItems.length >= 10) {
        data[graveCount] = dataItems; //put the info in a 2d array
        graveCount++; //Counts how many matches have been loaded
      
      }
  }
  

  
}
