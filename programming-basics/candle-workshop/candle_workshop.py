SOURCE_FILE: str = "workshop.csv"

TEALIGHT_PRICE: int = 650
PILLAR_PRICE: int = 1900
SCENTED_PRICE: int = 2600


class Day:
    def __init__(self, row: str) -> None:
        parts: list[str] = row.strip().split(";")
        self.number: int = int(parts[0])
        self.tealight_made: int = int(parts[1])
        self.tealight_sold: int = int(parts[2])

    def income(self) -> int:
        return self.tealight_sold * TEALIGHT_PRICE


def read_days(file_name: str) -> list[Day]:
    days: list[Day] = []
    with open(file_name, encoding="utf-8") as file:
        file.readline()
        for line in file:
            days.append(Day(line))
    return days


days: list[Day] = read_days(SOURCE_FILE)

total_income: int = 0
for day in days:
    total_income += day.income()
print(f"1. feladat: Az összes bevétel: {total_income} Ft")
