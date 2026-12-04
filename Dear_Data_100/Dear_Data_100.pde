
// FONT

PFont Tittlefont; // creates a variable which sets the name for the font

// SHAPE POSITIONING

int[] circleX = {100, 250, 400, 600, 850, 750,
  150, 350, 500, 900, 650, 320}; // creates a variable which is an array and is used as the x axis of the circles
int[] circleY = { -50, -100, -150, -200, -250, -300,
  -350, -400, -450, -500, -550, -600}; //creates a variable which is an array and is used as the y axis of the circles

int[] diamondX = {
  200, 420, 700, 900, 150, 350,
  600, 800, 250, 460, 750, 490
};//creates a variable which is an array and is used as the x axis of the Dimonds

int[] diamondY = {
  -75, -125, -175, -225, -275, -325,
  -375, -425, -475, -525, -575, -625
};//creates a variable which is an array and is used as the y axis of the Dimonds


// SHAPE SPEED (ANIMATION)

float[] Yvelocity = {1.2, 2.1, 1.8, 2.5, 1.4, 1.7, 2.0, 1.3, 2.2, 1.5, 1.9, 2.4}; // this array sets the vertical speed of the shapes

int[] circleStopY = {
  180, 420, 620, 260, 500, 680,
  330, 570, 120, 450, 240, 650
}; // here i have created an array which is used to set a stoping point for the circles

int[] diamondStopY = {
  520, 180, 380, 620, 260, 480,
  130, 350, 680, 240, 560, 420
};// here i have created an array which is used to set a stoping point for the dimonds

// COLOURS

color[] colours = {
  color(121, 1, 1, 180),
  color(121, 1, 71, 180),
  color(115, 1, 121, 180),
  color(115, 115, 20, 180),
  color(71, 1, 121, 180),
  color(17, 1, 121, 180),
  color(1, 62, 121, 180),
  color(1, 88, 121, 180),
  color(121, 75, 1, 180),
  color(121, 53, 1, 180),
  color(1, 121, 84, 180),
  color(1, 121, 38, 180)
}; //  this array sets the colours of the shapes including both dimonds and circles

// KEY DATA

int[] keyX = {
  720, 720, 720, 720, 720, 720, 720, 720, 720, 720, 720, 720
};//this is the x coordinates for the circles in the key

int[] keyY = {
  155, 195, 235, 275, 315, 355, 395, 435, 475, 515, 555, 595
};//this is the y coordinates for the circles in the key


// WEEK SELECTION

int selectedWeek = 1;
int[] currentDayUses;
int [] currentNightUses;

boolean showUses = false;

// CLASS FOR WEEK SELECTION

class WeekData { // i have created a class called weekdata including 2 types of arrays one for day uses and one for night uses
  int[] dayUses;
  int[] nightUses;

  WeekData(int[] day, int[] night) { // there to tell Processing which arrays to store in the object when it is created
    // week data consists of day and night data if which day = dayuses and night = nightuses
    dayUses = day;
    nightUses = night;
  }
}
int[] totalDayUses = new int[12];
int[] totalNightUses = new int[12];

// WEEK OBJECTS

WeekData week1;
WeekData week2;
WeekData week3;


// WEEK 1 DATA

int[] week1DayUses = {
  5, 2, 1, 5, 0, 5,
  0, 5, 2, 0, 0, 0
};

int[] week1NightUses = {
  5, 0, 0, 0, 7, 7,
  7, 0, 2, 2, 1, 1
};

// WEEK 2 DATA

int[] week2DayUses = {
  7, 3, 0, 2, 0, 7,
  1, 0, 0, 0, 1, 1
};

int[] week2NightUses = {
  7, 0, 0, 0, 6, 7,
  6, 0, 0, 2, 0, 0
};

// WEEK 3 DATA

int [] week3DayUses = {
  7, 1, 6, 0, 0, 7,
  2, 0, 0, 0, 0, 0
};
int [] week3NightUses = {
  7, 0, 0, 0, 1, 7,
  4, 0, 0, 0, 0, 6
};

void setup()
{
  size(1000, 750); // size of overall canvas
  Tittlefont = loadFont("MalgunGothic-48.vlw"); // font is inserted

  week1 = new WeekData(week1DayUses, week1NightUses);
  week2 = new WeekData(week2DayUses, week2NightUses);
  week3 = new WeekData(week3DayUses, week3NightUses);
  //Three WeekData objects (week1, week2 and week3) are created, allowing related data to be stored in a single object rather than using separate arrays

  for (int i = 0; i < 12; i++)
  {
    totalDayUses[i] =
      (week1DayUses[i] +
      week2DayUses[i] +
      week3DayUses[i]);

    totalNightUses[i] =
     (week1NightUses[i] +
      week2NightUses[i] +
      week3NightUses[i]);
  }
}

void draw()
{

  background(242, 239, 234); // colour of background
  fill(48, 58, 82); // text colour
  textAlign(CENTER);
  textSize(30);
  textFont(Tittlefont, 40);
  text("SKIN DIARY", 500, 50); // sets title

  textSize(20);
  text("Week 1", 400, 80);
  text("Week 2", 500, 80);
  text("Week 3", 600, 80);
  // sets subtittle for each week with the same font as the title
  if (selectedWeek == 4)
  {
    fill(48, 58, 82);
    textSize(20);
    text("TOTAL DATA", 500, 110);
  }
  noFill();
  stroke(255, 0, 0);
  strokeWeight(2);

  // WEEK SELECTION BUTTON

  if (selectedWeek == 1)// if week one is selected then create a red rectangle
  {
    rect(365, 58, 70, 30);
  }

  if (selectedWeek == 2)
  {
    rect(465, 58, 70, 30);
  }

  if (selectedWeek == 3)
  {
    rect(565, 58, 70, 30);
  }

  noStroke();

  for (int i = 0; i < 12; i++) // repeats 12 times once for each circle
  {
    if (circleY[i] < circleStopY[i]) // checks if the circle has reached its stopping position
    {
      circleY[i] += Yvelocity[i]; // moves the circle down by its velocity amount

      if (circleY[i] > circleStopY[i]) // checks if the circle has gone past its stopping position
      {
        circleY[i] = circleStopY[i]; // places the circle exactly on the stopping position
      }
    }
  }

  for (int i = 0; i < 12; i++) // repeats 12 times once for each Diamond
  {
    if (diamondY[i] < diamondStopY[i]) // checks if the Diamond has reached its stopping position
    {
      diamondY[i] += Yvelocity[i]; // moves the diamond down by its velocity amount

      if (diamondY[i] > diamondStopY[i]) // checks if the diamond has gone past its stopping position
      {
        diamondY[i] = diamondStopY[i]; // places the diamond exactly on the stopping position
      }
    }
  }

  int[] currentDayUses;
  int [] currentNightUses;

  WeekData currentWeek; // variable called currentWeek that can store a WeekData object

  if (selectedWeek == 1)
  {
    currentWeek = week1;
    currentDayUses = currentWeek.dayUses; //Goes inside the currentWeek object and gets its dayUses array
    currentNightUses = currentWeek.nightUses;
  } else if (selectedWeek == 2)
  {
    currentWeek = week2;
    currentDayUses = currentWeek.dayUses;
    currentNightUses = currentWeek.nightUses;
  } else if (selectedWeek == 3)
  {
    currentWeek = week3;
    currentDayUses = currentWeek.dayUses;
    currentNightUses = currentWeek.nightUses;
  } else
  {
    currentDayUses = totalDayUses;
    currentNightUses = totalNightUses;
  }
  // Changes the displayed data based on the selected week.

  // Gets the day and night data from the selected week object.


  for (int i = 0; i < 12; i++) {// Repeats for every coordinate in the array, increasing i by one each time to select the next position
    if (currentDayUses[i] > 0) { // if the number of uses in the day is greater than 0 than do 20 + day usage x 10
      float circleSize = 20 + currentDayUses[i]*10; // this will also go through the for loop until i=12 that is when the sattement wil be false and it will stop creating circles and changing it sizes

      fill(colours[i]);
      stroke(55, 45, 45);
      strokeWeight(1.5);
      ellipse(circleX[i], circleY[i],
        circleSize, circleSize); // here ive used the varibale circle size to determine the size of the circle

      if (showUses)
      {
        fill(255);
        textAlign(CENTER, CENTER);
        textSize(16);
        text(currentDayUses[i], circleX[i], circleY[i]); // this makes the number of uses appear on the circles center in a white text
      }
    }
  }
  for (int i = 0; i < 12; i++) {
    if (currentNightUses[i] > 0)
    {
      float diamondSize = 20 + currentNightUses[i] * 10;

      fill(colours[i]);
      stroke(55, 45, 45);
      strokeWeight(1.5);

      quad(
        diamondX[i], diamondY[i] - diamondSize/2,
        diamondX[i] + diamondSize/2, diamondY[i],
        diamondX[i], diamondY[i] + diamondSize/2,
        diamondX[i] - diamondSize/2, diamondY[i]
        );
      if (showUses)
      {
        fill(255);
        textAlign(CENTER, CENTER);
        textSize(14);
        text(currentNightUses[i], diamondX[i], diamondY[i]); // this makes the number of uses appear on the dimonds center in a white text
      }
    }
  }

  if (keyPressed && key == 'k')// if the key "k" is pressed and the and statement is true then draw a white box
  {
    stroke(0);
    strokeWeight(2);
    fill(255);
    rect(700, 75, 300, 600); // this creates the white rectangle for the key

    fill(0);
    textAlign(LEFT);
    textSize(25);
    text("SKINCARE KEY", 720, 115);// this creates the title on the write rectangle

    textAlign(LEFT);
    textSize(16);
    text("COSRX Salicylic Acid Cleanser", 740, 160);
    text("Medicube Vitamin C Toner Pads", 740, 200);
    text("Vitamin C Serum", 740, 240);
    text("Beauty of Joseon SPF", 740, 280);
    text("Purito Retinol + Retinal Serum", 740, 320);
    text("Skin1004 Probio-Cica Moisturiser", 740, 360);
    text("Lip Mask", 740, 400);
    text("Nivea Thiamidol Serum", 740, 440);
    text("Whipped Ddalva Cleanser", 740, 480);
    text("Hyaluronic Acid Eye Patches", 740, 520);
    text("Mixoon Bean Essence", 740, 560);
    text("Hyaluronic Acid ", 740, 600);
    //this creates a list of all the things that are included in the key (so all the names of the skincare brands)
    text("DAY", 740, 645);
    text("NIGHT", 840, 645);
    stroke(0);
    fill(255);
    ellipse(800, 638, 20, 20);
    quad(910, 630, 920, 640, 910, 650, 900, 640); // this creates the shapes that diffrentiate day and night on the key with its labels

    for (int i = 0; i < 12; i++)// this code repeats 12 times untill all the items from the array are used and the statment becomes false
    {
      fill(colours[i]);
      ellipse(keyX[i], keyY[i], 20, 20);
      // this creates circles with the coresponding colours next to each skincare brand name to diffrentiate the brands
    }
  }
}

// WEEK SELECTION BUTTON

void mousePressed()
{
  if (mouseX > 370 && mouseX < 430 &&
    mouseY > 60 && mouseY < 90) // if the mouse is pressed in this area than the rectangle will appear
  {
    selectedWeek = 1;
  } else if (mouseX > 470 && mouseX < 530 &&
    mouseY > 60 && mouseY < 90) // if the mouse is pressed in this area than the rectangle will appear
  {
    selectedWeek = 2;
  } else if (mouseX > 570 && mouseX < 630 &&
    mouseY > 60 && mouseY < 90) // if the mouse is pressed in this area than the rectangle will appear
  {
    selectedWeek = 3;
  }
}

void keyPressed()
{
  if (key == ' ')
  {
    showUses = !showUses; // when i press the spacebar where showUses was false it will become not false which is 'true'
  }
  if (key == 't' || key == 'T')
  {
    selectedWeek = 4;
  }
}
