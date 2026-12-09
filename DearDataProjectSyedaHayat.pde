String[] bookData;
String[][] data;
Book[] books;
Book selected;
boolean isOpen = false;

float w = 40;
int booksPerShelf = 20;
float gap;

void setup() {
  size(1100, 700);
  
  bookData = loadStrings("myData.csv");
  data = new String[bookData.length][];
  
  for (int i = 0; i < bookData.length; i = i +1) {
    String[] dataItems = split(bookData[i], ","); 
    data[i] = new String[dataItems.length];
    for (int d = 0; d < dataItems.length; d = d + 1)  {
      data[i][d] = dataItems[d];
    }
  }

float shelfWidth = 1100 - 40;
gap = (shelfWidth - booksPerShelf * w) / (booksPerShelf - 1);

books = new Book[data.length];

for (int i = 0; i < data.length; i = i + 1) {
  String mood= (data[i][0]);
  String weather = (data[i][1]);
  books[i] = new Book (mood, weather, i);
} 
}

void draw() {
  background(95, 68, 57);
  drawShelf();
  
  for (int i = 0; i < books.length; i = i + 1) {
    books[i].display();
  } 
  
  if (isOpen) {
    selected.showPage();
  }
}
  
  void mousePressed() {
    if (isOpen) {
     isOpen = false;
    } else {
    for (int i = 0; i < books.length; i = i + 1)  {
      if (books[i].isClicked(mouseX, mouseY))  {
        selected = books[i];
        isOpen = true;
      }
    }
  }
  }
  
  void drawShelf() {
    fill(152, 116, 101);
    rect(0, 0, 1100, 20);
    rect(0,675, 1100, 25);
    rect(0, 135, 1100, 20);
    rect(0, 270, 1100, 20);
    rect(0, 405, 1100, 20);
    rect(0, 540, 1100, 20);
    rect(0, 0, 20, 700);
    rect(1080, 0, 20, 700);
  }
  
  
