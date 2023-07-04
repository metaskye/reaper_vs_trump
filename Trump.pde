class Trump
{
    //variables
    float size = 100;
    float x, y;
    float speed = 3;
    float vX = 1;
    float vY = 1;
    PImage trumpHead;
    
    
    //constructor
    Trump()
    {
        float dice = random(0, 100);
        if(dice < 50)
        {
            x = random(width);
            y = size/2;
        }
        
        else
        {
            x = -size/2;
            y = random(height);
        }
        
        vX = random(-speed, speed);
        vY = random(-speed, speed);
        trumpHead = loadImage("trump.png");

    }
    
    
    //functions
    void show()
    {
        image(trumpHead, x, y, size, size);
    }
    
    void movement()
    {
        x = x + vX;
        y = y + vY;
        
        if(x > width + size/2)
        {
            x = 0 - size/2;
        }
        
        if(x < 0 - size/2)
        {
            x = width + size/2;
        }
        
        if(y > height + size/2)
        {
            y = 0 - size/2;
        }
        
        if(y < 0 - size/2)
        {
            y = height + size/2;
        }
    }
}
