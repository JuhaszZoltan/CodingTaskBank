class QueenPuzzle
{
    private readonly int rows;
    private readonly int columns;
    private readonly int[,] board;

    public int SolutionCount { get; private set; }

    public QueenPuzzle(int rows, int columns)
    {
        this.rows = rows;
        this.columns = columns;
        board = new int[rows, columns];
    }

    // Királynőt tesz a megadott mezőre (1: királynő, 0: üres mező).
    public void PlaceQueen(int row, int column)
    {
        board[row, column] = 1;
    }

    // 1. feladat: kiírja a táblát, soronként, a számok között szóközzel.
    public void PrintBoard()
    {
    }

    // 2. feladat: igaz, ha a mezőt egyik fölötte lévő királynő sem üti.
    public bool IsSafe(int row, int column)
    {
        return false;
    }

    // Kész metódus: a megadott sortól lefelé az összes megoldást megkeresi. Az első hívása: FindSolutions(0).
    public void FindSolutions(int row)
    {
        if (row == rows)
        {
            SolutionCount++;
            Console.WriteLine($"\t{SolutionCount}. megoldás:");
            PrintBoard();
            return;
        }

        for (int column = 0; column < columns; column++)
        {
            if (IsSafe(row, column))
            {
                board[row, column] = 1;
                FindSolutions(row + 1);
                board[row, column] = 0;
            }
        }
    }
}
