// Egy benzinkút árváltozásainak naptára. A szabályok:
//   - DaysInMonth: hány napos a hónap (február szökőévben 29 napos);
//   - DaysBetween: hány nap telt el két árváltozás között. A két nap azonos hónapban
//     vagy két egymást követő hónapban van, és a korábbi az első;
//   - LongestGap: a leghosszabb idő napokban, amíg nem változott az ár. A lista dátum
//     szerint növekvő. Ha kettőnél kevesebb nap van benne, az eredmény 0.
// A program 2001 és 2099 közötti évekkel dolgozik: ezek közül a 4-gyel oszthatók a szökőévek.
public static class PriceCalendar
{
    public static int DaysInMonth(int year, int month)
    {
        int[] days = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
        if (month == 2 && year % 4 == 0)
        {
            return 29;
        }
        return days[month - 1];
    }

    public static int DaysBetween(DateOnly previous, DateOnly current)
    {
        if (previous.Year == current.Year && previous.Month == current.Month)
        {
            return current.Day - previous.Day;
        }

        // ami a korábbi hónapból még hátravolt, és ami az újból eltelt
        return DaysInMonth(current.Year, current.Month) - previous.Day + current.Day;
    }

    public static int LongestGap(List<DateOnly> changes)
    {
        int longest = 0;
        for (int i = 1; i < changes.Count - 1; i++)
        {
            int gap = DaysBetween(changes[i - 1], changes[i]);
            if (gap > longest)
            {
                longest = gap;
            }
        }
        return longest;
    }
}
