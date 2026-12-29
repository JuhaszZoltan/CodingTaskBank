// Kész függvény, nem kell átírnod.
// count: hány pont legyen a körön
// lines: tömb, minden eleme két sorszám, például [[0, 1], [0, 2]]; a pontok számozása 0-tól indul
function drawGraph(count, lines) {
  const drawing = document.querySelector("#drawing");
  const point = (index) => {
    const angle = (index / count) * 2 * Math.PI - Math.PI / 2;
    return { x: 150 + 120 * Math.cos(angle), y: 150 + 120 * Math.sin(angle) };
  };
  const add = (name, attributes) => {
    const element = document.createElementNS("http://www.w3.org/2000/svg", name);
    for (const key in attributes) {
      element.setAttribute(key, attributes[key]);
    }
    drawing.append(element);
  };

  drawing.replaceChildren();
  for (const [first, second] of lines) {
    const a = point(first);
    const b = point(second);
    add("line", { x1: a.x, y1: a.y, x2: b.x, y2: b.y });
  }
  for (let i = 0; i < count; i++) {
    const center = point(i);
    add("circle", { cx: center.x, cy: center.y, r: 9 });
  }
}
