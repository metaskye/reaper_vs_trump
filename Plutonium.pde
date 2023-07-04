class Plutonium
{
    //variables
    float size = 50;
    float x, y;
    float speed = 3;
    float vX = 1;
    float vY = 1;
    PImage plutonium;
    
    //constructor
    Plutonium()
    {
        float dice = random(0, 1000);
        if(dice < 500)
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
        plutonium = loadImage("radioactive.png");
    }
    
    //functions
    void show()
    {
        image(plutonium, x, y);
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
