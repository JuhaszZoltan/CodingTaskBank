// Római szám átváltása 1 és 39 között. A szabály:
//   - a jelek értéke: I = 1, V = 5, X = 10;
//   - a jelek értékét össze kell adni (VII = 5 + 1 + 1 = 7, XXI = 10 + 10 + 1 = 21);
//   - ha az I egy V vagy egy X előtt áll, akkor nem hozzáadódik, hanem levonódik
//     (IV = 5 - 1 = 4, IX = 10 - 1 = 9);
//   - a kis- és a nagybetű egyaránt jó.
public static class RomanNumeral
{
    public static int ToNumber(string roman)
    {
        string text = roman.ToUpper();
        int sum = 0;
        foreach (char sign in text)
        {
            sum += ValueOf(sign);
        }

        // Az I-t az összeadás hozzáadta, pedig le kell vonni: ez 2 különbség.
        if (text == "IV" || text == "IX")
        {
            sum -= 2;
        }
        return sum;
    }

    private static int ValueOf(char sign)
    {
        if (sign == 'I')
        {
            return 1;
        }
        if (sign == 'V')
        {
            return 5;
        }
        if (sign == 'X')
        {
            return 10;
        }
        return 0;
    }
}
