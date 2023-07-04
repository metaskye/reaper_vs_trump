void keyPressed()
{

    if (key == 'a')
    {
        theReaper.moveLeft();
    }

    if (key == 'd')
    {
        theReaper.moveRight();
    }

    if (key == 'w')
    {
        theReaper.moveUp();
    }

    if (key == 's')
    {
        theReaper.moveDown();
    }

    //Bullet trigger
    if (key == ' ')
    {
        //Laser bullets go upwards
        Laser newLaser = new Laser();
        newLaser.x = theReaper.x;
        newLaser.y = theReaper.y;
        newLaser.vX = 0;
        newLaser.vY = -newLaser.speed;
        laserList.add(newLaser);

        //Laser bullets go downwards
        if (powerlevel >= 2)
        {
            Laser newLaser2 = new Laser();
            newLaser2.x = theReaper.x;
            newLaser2.y = theReaper.y;
            newLaser2.vX = 0;
            newLaser2.vY = newLaser.speed;
            laserList.add(newLaser2);
        }
        
        //Laser bullets go left
        if (powerlevel >= 3)
        {
            Laser newLaser3 = new Laser();
            newLaser3.x = theReaper.x;
            newLaser3.y = theReaper.y;
            newLaser3.vX = -newLaser.speed;
            newLaser3.vY = 0;
            laserList.add(newLaser3);
        }
        
        //Laser bullets go right
        if (powerlevel >= 4)
        {
            Laser newLaser4 = new Laser();
            newLaser4.x = theReaper.x;
            newLaser4.y = theReaper.y;
            newLaser4.vX = newLaser.speed;
            newLaser4.vY = 0;
            laserList.add(newLaser4);
        
        }
        
        
    }
}

void keyReleased()
{    
    if (key == 'a' || key == 'd')
    {
        theReaper.stopMovementX();
    }

    if (key == 'w' || key == 's')
    {
        theReaper.stopMovementY();
    }
}
