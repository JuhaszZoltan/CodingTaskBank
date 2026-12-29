function calculate() {
  const width = 297;
  const height = 420;
  const price = 32;

  const area = (width * height) / 10000;
  const cost = Math.round(area * price);

  console.log(area, price, cost);
}
