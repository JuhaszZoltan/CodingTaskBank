// Mikor mi írható a palackra? A határértékek mg/l-ben értendők.
// above: az érték nagyobb a határnál, below: az érték kisebb nála
const rules = [
  { ingredient: "bicarbonate", relation: "above", limit: 600, label: "Hidrogén-karbonátot tartalmaz" },
  { ingredient: "sulfate", relation: "above", limit: 200, label: "Szulfátot tartalmaz" },
  { ingredient: "chloride", relation: "above", limit: 200, label: "Kloridot tartalmaz" },
  { ingredient: "calcium", relation: "above", limit: 150, label: "Kalciumot tartalmaz" },
  { ingredient: "magnesium", relation: "above", limit: 50, label: "Magnéziumot tartalmaz" },
  { ingredient: "fluoride", relation: "above", limit: 1, label: "Fluoridot tartalmaz" },
  { ingredient: "sodium", relation: "above", limit: 200, label: "Nátriumot tartalmaz" },
  { ingredient: "sodium", relation: "below", limit: 20, label: "Alkalmas nátriumszegény étrendhez" },
];
