const string InputPath = @"..\..\..\data\workshop.csv";

List<Day> days = ReadDays(InputPath);

int totalIncome = 0;
foreach (Day day in days)
{
    totalIncome += day.Income();
}
Console.WriteLine($"1. feladat: Az összes bevétel: {totalIncome} Ft");

List<Day> ReadDays(string path)
{
    List<Day> result = [];
    string[] lines = File.ReadAllLines(path);
    for (int i = 1; i < lines.Length; i++)
    {
        result.Add(new Day(lines[i]));
    }
    return result;
}
