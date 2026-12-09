class Book {
  float x, y, w, h;
  color c;
  String mood;
  String weather;
  String[] info;
  int steps;


  Book(String newMood, String newWeather, int i) {
    
    mood = newMood;
    weather = newWeather;
    info = data[i];
    steps = int(info[2]);
    w = 40;
    h = pickHeight(mood);
    c = pickColour(weather);
    
    int col = i % booksPerShelf;
    int row = i / booksPerShelf;
    
    x = 20 + col * (w + gap);
    
    float shelf = 135 + row * 135;
    
    y = shelf - h;
  }
  
    void display() {
      fill(c);
      rect(x, y, w, h);
      fill(0);
      textSize(w/3);
      textAlign(CENTER, CENTER);
      text(mood, x + w/2, y + h / 4);
    }
    
     boolean isClicked(float px, float py)  {
       if (px > x && px < x + w && py > y && py < y + h) {
         return true;
       } else {
         return false;
     }
     }
     
     void showPage() {
       fill(0, 150);
       rect(0, 0, width, height);
       
       fill(250, 240, 200);
       rect(300, 150, 500, 400);
       
       fill(0);
       textAlign(CENTER, CENTER);
       textSize(25);
       text("Step Count", width/2, 220);
       
       textSize(100);
       text(steps, width/2, 330);
       
       textSize(20);
       text("Mood: " + mood + " Weather: " + weather, width/2, 430);
       
       textSize(20);
       text("Click anywhere to close", width/2, 510);
     }
     
    // emotion sets the height
    float pickHeight(String emotion)  {
      if (emotion.equals("happy"))  {
        return 100;
      } else if(emotion.equals("tired"))  {
        return 80;
      } else {
        return 60;
      }
    }
    

    color pickColour(String weather)  {
      if (weather.equals("sunny"))  {
        return color(250, 219, 40);   // yellow
      } else if(weather.equals("cloudy"))  {
        return color(152, 149, 149);  // grey
      } else {
        return color(149, 185, 255);  // blue
      }
    
    }
}
