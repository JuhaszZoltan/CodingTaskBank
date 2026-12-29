// Számjegyes játékok 0 és 9999 közötti egész számokkal. A szabályok:
//   - DigitCount: hány számjegyből áll a szám (a 0 is egy számjegy);
//   - IsArmstrong: igaz, ha a számjegyeket annyiadik hatványra emelve, ahány jegyű a szám,
//     az összegük maga a szám (153 = 1*1*1 + 5*5*5 + 3*3*3);
//   - ArmstrongNumbers: a két határ közötti Armstrong-számok növekvő sorrendben,
//     a két határt is beleértve. Ha nincs ilyen, a lista üres.
// A Power kész és jó, a másik három metódust neked kell megírnod.
public static class DigitTools
{
    public static int Power(int number, int exponent)
    {
        int result = 1;
        for (int i = 0; i < exponent; i++)
        {
            result *= number;
        }
        return result;
    }

    public static int DigitCount(int number)
    {
        throw new NotImplementedException();
    }

    public static bool IsArmstrong(int number)
    {
        throw new NotImplementedException();
    }

    public static List<int> ArmstrongNumbers(int from, int to)
    {
        throw new NotImplementedException();
    }
}
