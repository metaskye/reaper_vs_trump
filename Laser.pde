class Laser
{
    //variables
    float x, y;
    float speed = 10;
    float vX = 0;
    float vY = -1;
    
    //constructor
    Laser()
    {
        x = width/2;
        y = height/2; 
        vX = speed;
        vY = -speed;
    }
    
    //functions
    void show()
    {
        stroke(0, 255, 0);
        line(x -15, y-10, x -15, y-15);
        line(x +10, y-10, x +10, y-15);
        
    }
    
    void movement()
    {
        y = y + vY;
        x = x + vX;
    }
    
}
