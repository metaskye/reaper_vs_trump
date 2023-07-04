class Reaper
{
    //variables
    float x, y;
    float speed = 20;
    float vX = 0;
    float vY = 0;
    PImage reaperHead;
    
    //constructor
    Reaper()
    {
        x = width/2;
        y = height/2;
    }
    
    //functions
    void show()
    {
        image(reaperHead, x, y);   
    }
    
    void movement()
    {
        x = x + vX;
        y = y + vY;
        
        if(x > width)
        {
            vX = -1;
        }
        
        if(x < 0)
        {
            vX = 1;
        }
        
        if(y > height)
        {
            vY = -1;
        }
        
        if(y < 0)
        {
            vY = 1;
        }
    }   
    
    void moveUp()
    {
        vY = -7;
    }
    
    void moveDown()
    {
        vY = 7;
    }
    
    void moveLeft()
    {
        vX = -7;
    }
    
    void moveRight()
    {
        vX = 7;
    }

    void stopMovementX()
    {
        vX = 0;
    }
    
    void stopMovementY()
    {
        vY = 0;
    }
}
