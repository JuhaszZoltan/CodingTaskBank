// A rajtszám első betűjéből megadja a táv hosszát.
class RaceDistance
{
    private readonly string startNumber;

    public int Kilometres => startNumber[0] switch
    {
        'M' => 18,
        'R' => 36,
        'K' => 58,
        'H' => 92,
        _ => 0
    };

    public RaceDistance(string startNumber)
    {
        this.startNumber = startNumber;
    }
}
