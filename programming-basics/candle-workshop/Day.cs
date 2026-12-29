class Day
{
    public const int TealightPrice = 650;
    public const int PillarPrice = 1900;
    public const int ScentedPrice = 2600;

    public int Number { get; set; }
    public int TealightMade { get; set; }
    public int TealightSold { get; set; }

    public Day(string line)
    {
        string[] t = line.Split(';');
        Number = int.Parse(t[0]);
        TealightMade = int.Parse(t[1]);
        TealightSold = int.Parse(t[2]);
    }

    public int Income()
    {
        return TealightSold * TealightPrice;
    }
}
