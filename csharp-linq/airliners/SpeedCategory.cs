// Az utazósebesség (km/h) kategóriája.
class SpeedCategory
{
    public static readonly string[] AllNames = ["alacsony sebességű", "szubszonikus", "transzszonikus", "szuperszonikus"];

    private readonly int speed;

    public string Name => speed switch
    {
        < 500 => AllNames[0],
        < 1000 => AllNames[1],
        < 1200 => AllNames[2],
        _ => AllNames[3]
    };

    public SpeedCategory(int speed)
    {
        this.speed = speed;
    }
}
