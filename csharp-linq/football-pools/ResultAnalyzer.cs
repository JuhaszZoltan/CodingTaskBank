// Egy forduló 14 karakteres eredménysorát vizsgálja: 1, 2 vagy X.
class ResultAnalyzer
{
    private readonly string results;

    private int DrawCount => Count('X');

    public bool HasNoDraw => DrawCount == 0;

    public ResultAnalyzer(string results)
    {
        this.results = results;
    }

    private int Count(char outcome)
    {
        int count = 0;
        foreach (char result in results)
        {
            if (result == outcome)
            {
                count++;
            }
        }
        return count;
    }
}
