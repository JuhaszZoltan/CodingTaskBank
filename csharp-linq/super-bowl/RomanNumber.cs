// Egy római szám és az értéke. A szám végén pont is állhat, például "XIV.".
class RomanNumber
{
    private static readonly Dictionary<char, int> values = new()
    {
        ['I'] = 1, ['V'] = 5, ['X'] = 10, ['L'] = 50, ['C'] = 100, ['D'] = 500, ['M'] = 1000
    };

    public string Text { get; }

    public int Value
    {
        get
        {
            int value = 0;
            for (int i = 0; i < Text.Length; i++)
            {
                if (i + 1 < Text.Length && values[Text[i]] < values[Text[i + 1]])
                {
                    value -= values[Text[i]];
                }
                else
                {
                    value += values[Text[i]];
                }
            }
            return value;
        }
    }

    public RomanNumber(string text)
    {
        Text = text.TrimEnd('.').ToUpper();
    }
}
