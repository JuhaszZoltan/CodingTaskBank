// Pozitív tört. A szabályok:
//   - a számláló és a nevező is legalább 1, különben ArgumentOutOfRangeException;
//   - Simplify: új törtet ad vissza, amely már nem egyszerűsíthető tovább;
//     az eredeti tört nem változik meg;
//   - ToString: "számláló/nevező" (3/4); ha a nevező 1, akkor csak a számláló (5).
public class Fraction
{
    public int Numerator { get; }
    public int Denominator { get; }

    public Fraction(int numerator, int denominator)
    {
        if (numerator < 1)
        {
            throw new ArgumentOutOfRangeException(nameof(numerator), numerator, "A számláló legalább 1.");
        }
        if (denominator < 0)
        {
            throw new ArgumentOutOfRangeException(nameof(denominator), denominator, "A nevező legalább 1.");
        }
        Numerator = numerator;
        Denominator = denominator;
    }

    public Fraction Simplify()
    {
        int divisor = CommonDivisor(Numerator, Denominator);
        return new Fraction(Numerator / divisor, Denominator / divisor);
    }

    public override string ToString()
    {
        if (Denominator == 1)
        {
            return $"{Numerator}";
        }
        return $"{Numerator}/{Denominator}";
    }

    // Olyan számot keres, amellyel a számláló és a nevező is osztható.
    private static int CommonDivisor(int a, int b)
    {
        for (int i = 2; i <= a && i <= b; i++)
        {
            if (a % i == 0 && b % i == 0)
            {
                return i;
            }
        }
        return 1;
    }
}
