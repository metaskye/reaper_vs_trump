int state;

//Sound
import processing.sound.*;
SoundFile sound;

//Objects
Reaper theReaper;
ArrayList<Trump> trumpList = new ArrayList<Trump>();
ArrayList<Laser> laserList = new ArrayList<Laser>();
ArrayList<Plutonium> plutoniumList = new ArrayList<Plutonium>();

//Images
PImage reaper;
PImage beatTrumpText;
PImage pressSpaceText;
PImage gameOverText;
PImage winText;

//Score text
int score = 0;
PFont newFont;

//Power
int powerlevel = 1;

//Timer
Timer startTimer;

void setup()
{
    size(1000, 800);

    //Play sound
    sound = new SoundFile(this, "behemothSoundtrack.wav");
    sound.loop();

    theReaper = new Reaper();

    initGame();

    startTimer = new Timer(60);

    //Images
    reaper = loadImage("grim_reaper_resized.png");
    beatTrumpText = loadImage("CAN-DEATH-BEAT-TRUMP-3.png");
    gameOverText = loadImage("GAME-OVER-2.png");
    theReaper.reaperHead = loadImage("reaper_head.png");
    winText = loadImage("WIN.png");

    //resetGame();
    state = 1;
}

void draw()
{
    if (state == 1)
    {
        startScreen();
    }

    if (state == 2)
    {
        gameScreen();
    }

    if (state == 3)
    {
        endScreen();
    }
    
    if(state == 4)
    {
        winGame();
    }
}



//Startscreen state = 1
void startScreen()
{
    background(0);

    //Reaper image
    imageMode(CENTER);
    image(reaper, width/2, 350, 300, 362);

    //Text image
    imageMode(CENTER);
    image(beatTrumpText, width/2, 550, 900, 98);

    if (keyPressed && key == ' ')
    {
        state = 2;
    }
}


//Gamescreen state = 2
void gameScreen()
{
    background(0);
    
    //Timer
    startTimer.countDown();
    text(startTimer.getTime(), 769, 50);
    newFont = createFont("Courier", 32);
    textFont(newFont);

    //Show score
    text(score, 100, 50);
    newFont = createFont("Courier", 32);
    textFont(newFont);

    //Show the head of the reaper
    theReaper.show();
    theReaper.movement();

    //Get laser from index
    for (int laserIndex = 0; laserIndex < laserList.size(); laserIndex = laserIndex + 1)
    {
        Laser laserPointer = laserList.get(laserIndex);

        boolean laserHit = false;

        laserPointer.movement();

        for (int trumpIndex = 0; trumpIndex < trumpList.size(); trumpIndex = trumpIndex + 1)
        {
            Trump trumpPointer = trumpList.get(trumpIndex);

            //line(laserPointer.x, laserPointer.y, trumpPointer.x, trumpPointer.y);

            float distanceBetweenLaserAndTrump = dist(laserPointer.x, laserPointer.y, trumpPointer.x, trumpPointer.y);

            if (distanceBetweenLaserAndTrump < 50 && !laserHit )
            {

                
                if(trumpPointer.size <= 50)
                {
                    trumpList.remove(trumpIndex);
                    score = score + 25;
                }
                
                else
                {
                    //Laser and trump collision
                    Trump theTrump = new Trump();
                    theTrump.size = theTrump.size/2;
                    theTrump.x = trumpPointer.x;
                    theTrump.y = trumpPointer.y;
                    trumpList.add(theTrump);
                    
                    
                    theTrump = new Trump();
                    theTrump.size = theTrump.size/2;
                    theTrump.x = trumpPointer.x;
                    theTrump.y = trumpPointer.y;
                    trumpList.add(theTrump);
                    
                    
                    laserHit = true;
                    score = score + 50;
                    trumpList.remove(trumpIndex);
                }
                
            }
        }

        laserPointer.show();

        if (laserHit == true)
        {
            laserList.remove(laserIndex);
        }
    }

    //Get trump from index
    for (int trumpIndex = 0; trumpIndex < trumpList.size(); trumpIndex = trumpIndex + 1)
    {   
        Trump trumpPointer = trumpList.get(trumpIndex);
        trumpPointer.show();
        trumpPointer.movement();

        //line(theReaper.x, theReaper.y, trumpPointer.x, trumpPointer.y);

        float distanceBetweenReaperAndTrump = dist(theReaper.x, theReaper.y, trumpPointer.x, trumpPointer.y);

        if (distanceBetweenReaperAndTrump < 50)
        {
            state = 3;
        }
    }

    //Get plutonium from index
    for (int plutoniumIndex = 0; plutoniumIndex < plutoniumList.size(); plutoniumIndex = plutoniumIndex + 1)
    {   
        Plutonium plutoniumPointer = plutoniumList.get(plutoniumIndex);
        plutoniumPointer.show();
        plutoniumPointer.movement();

        //line(theReaper.x, theReaper.y, plutoniumPointer.x, plutoniumPointer.y);

        float distanceBetweenReaperAndPlutonium = dist(theReaper.x, theReaper.y, plutoniumPointer.x, plutoniumPointer.y);

        if (distanceBetweenReaperAndPlutonium < 50)
        {
            //Reaper gets more laser bullets
            powerlevel++;
            plutoniumList.remove(plutoniumIndex);
        }
    }

    //For loop checks if laser bullets leave the screen
    for (int laserIndex = 0; laserIndex < laserList.size(); laserIndex++)
    {
        Laser currentLaser = laserList.get(laserIndex);

        if (currentLaser.y < 0)
        {
            laserList.remove(laserIndex);
        }
    }

    float dice = random (0, 500);
    if (dice < 10)
    {
        trumpList.add(new Trump());
    }
    
    if(trumpList.size() == 0)
    {
        state = 4;
    }
}


//Gamescreen state = 3
void endScreen()
{
    background(0);

    //Text image
    imageMode(CENTER);
    image(gameOverText, width/2, height/2, 900, 105);

    initGame();

    if (keyPressed && key == ' ')
    {
        state = 2;
    }
}

//WinGame state = 4
void winGame()
{
    background(0);
    
    //Text image
    imageMode(CENTER);
    image(winText, width/2, height/2, 900, 99);

    initGame();

    if (keyPressed && key == ' ')
    {
        state = 2;
    }
}

void initGame()
{

    trumpList.clear();
    //Trump index
    for (int trumpIndex = 0; trumpIndex < 30; trumpIndex = trumpIndex + 1)
    {
        trumpList.add(new Trump());
    }

    plutoniumList.clear();
    //Plutonium index
    for (int plutoniumIndex = 0; plutoniumIndex < 3; plutoniumIndex = plutoniumIndex + 1)
    {
        plutoniumList.add(new Plutonium());
    }
    
    laserList.clear();
    
    powerlevel = 1;
    
    score = 0;
    
    startTimer = new Timer(60);
}
