class AdfgvxCipher
{
    private const int Size = 6;
    private const string Letters = "ADFGVX";

    private readonly char[,] codeTable = new char[Size, Size];
    private readonly string message;
    private readonly string key;

    // A kódtábla fájljának útvonala, a kisbetűs üzenet és a nagybetűs kulcs.
    public AdfgvxCipher(string tablePath, string message, string key)
    {
        this.message = message;
        this.key = key;

        string[] lines = File.ReadAllLines(tablePath);
        for (int row = 0; row < Size; row++)
        {
            for (int column = 0; column < Size; column++)
            {
                codeTable[row, column] = lines[row][column];
            }
        }
    }

    // 2. feladat: az üzenet szóközök nélkül, a végén a szükséges számú 'x'.
    public string PreparedMessage()
    {
        return "";
    }

    // 3. feladat: egy karakter betűpárja, például 's' → "VD".
    public string PairOf(char character)
    {
        return "";
    }

    // 4. feladat: az előkészített üzenet minden karaktere helyett a betűpárja.
    public string Substituted()
    {
        return "";
    }

    // Kész metódus, nem kell módosítanod: oszloponként olvassa ki a betűpárokat.
    public string Encoded()
    {
        string substituted = Substituted();
        int rowCount = substituted.Length / key.Length;

        string result = "";
        foreach (char letter in key.Order())
        {
            int column = key.IndexOf(letter);
            for (int row = 0; row < rowCount; row++)
            {
                result += substituted[row * key.Length + column];
            }
        }
        return result;
    }
}
