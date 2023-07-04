class Timer
{
    //Variables
    float Time;
    
    //Constructor
    Timer(float set)
    {
        Time = set;
    }
    
    //Functions
    float getTime()
    {
        return(Time);
    }
    
    void setTime(float set)
    {
        Time = set;
    }
    
    void countDown()
    {
        Time -= 1/frameRate;
    }
    
}
