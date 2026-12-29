// Kész kiszolgáló a Kattogó Óraműhely feladathoz. Indítás: node server.mjs
// Csak a memóriában tárol: ha leállítod, minden visszaáll a kezdőállapotra.
import { createServer } from 'node:http';

const PORT = 3000;
const DELAY_MS = 400;
// Egy munkalap csak ebben a sorrendben, lépésenként haladhat.
const STATUSES = ['received', 'repairing', 'ready', 'handedOver'];

function daysAgo(days) {
  const date = new Date();
  date.setDate(date.getDate() - days);
  return date.toISOString().slice(0, 10);
}

let orders = [
  {
    id: 1,
    customerName: 'Tar Boldizsár',
    watchName: 'Zsebóra, ezüst',
    problem: 'Naponta tíz percet késik.',
    status: 'ready',
    price: 14500,
    receivedOn: daysAgo(16),
  },
  {
    id: 2,
    customerName: 'Kelemen Lenke',
    watchName: 'Fali kakukkos óra',
    problem: 'A kakukk csak félig jön ki.',
    status: 'repairing',
    price: null,
    receivedOn: daysAgo(9),
  },
  {
    id: 3,
    customerName: 'Fodor Zente',
    watchName: 'Búvárkaróra',
    problem: 'Bepárásodott az üveg.',
    status: 'received',
    price: null,
    receivedOn: daysAgo(2),
  },
  {
    id: 4,
    customerName: 'Tar Boldizsár',
    watchName: 'Csörgőóra',
    problem: 'Hajnali háromkor is csörög.',
    status: 'handedOver',
    price: 6000,
    receivedOn: daysAgo(31),
  },
  {
    id: 5,
    customerName: 'Rácz Emese',
    watchName: 'Ingaóra',
    problem: 'Költözés óta megáll az inga.',
    status: 'repairing',
    price: 22000,
    receivedOn: daysAgo(12),
  },
  {
    id: 6,
    customerName: 'Nyári Olivér',
    watchName: 'Női karóra',
    problem: 'Elszakadt a szíj, és elemcsere is kell.',
    status: 'received',
    price: 5500,
    receivedOn: daysAgo(1),
  },
];
let nextId = 7;

const ok = (body, status = 200) => ({ status, body });
const fail = (status, title, errors) => ({
  status,
  body: errors === undefined ? { title } : { title, errors },
});
const text = (value) => (typeof value === 'string' ? value.trim() : '');

function check(input) {
  const errors = {};
  if (text(input?.customerName).length < 3) errors.customerName = 'A név legalább 3 betű legyen.';
  if (text(input?.watchName) === '') errors.watchName = 'Írd be, melyik óráról van szó.';
  if (text(input?.problem).length < 5) errors.problem = 'Írd le legalább 5 betűvel, mi a baj.';
  if (text(input?.problem).length > 200)
    errors.problem = 'A hiba leírása legfeljebb 200 betű lehet.';
  const price = input?.price ?? null;
  if (price !== null && (!Number.isInteger(price) || price < 0)) {
    errors.price = 'Az ár nem negatív egész szám, vagy üres.';
  }
  return errors;
}

const fields = (input) => ({
  customerName: text(input.customerName),
  watchName: text(input.watchName),
  problem: text(input.problem),
  price: input.price ?? null,
});

function create(input) {
  const errors = check(input);
  if (Object.keys(errors).length > 0) return fail(400, 'A munkalap adatai hibásak.', errors);
  const order = { id: nextId++, ...fields(input), status: 'received', receivedOn: daysAgo(0) };
  orders.push(order);
  return ok(order, 201);
}

function update(order, input) {
  if (order.status === 'handedOver')
    return fail(409, 'A kiadott óra munkalapja már nem módosítható.');
  const errors = check(input);
  if (Object.keys(errors).length > 0) return fail(400, 'A munkalap adatai hibásak.', errors);
  if (order.status === 'ready' && (input.price ?? null) === null) {
    return fail(400, 'A munkalap adatai hibásak.', { price: 'Kész óránál az árat meg kell adni.' });
  }
  Object.assign(order, fields(input));
  return ok(order);
}

function changeStatus(order, input) {
  const next = STATUSES[STATUSES.indexOf(order.status) + 1];
  if (!STATUSES.includes(input?.status)) return fail(400, 'Nincs ilyen állapot.');
  if (input.status !== next)
    return fail(409, 'A munkalap közben megváltozott, ez a lépés most nem lehetséges.');
  if (next === 'ready' && order.price === null)
    return fail(409, 'Előbb add meg az árat, csak utána lehet kész.');
  order.status = next;
  return ok(order);
}

function remove(order) {
  if (order.status !== 'received')
    return fail(409, 'Csak olyan munkalap törölhető, amelyen még nem dolgoztunk.');
  orders = orders.filter((candidate) => candidate !== order);
  return ok(null, 204);
}

async function readJson(request) {
  let body = '';
  for await (const chunk of request) body += chunk;
  try {
    return JSON.parse(body);
  } catch {
    return null;
  }
}

async function answer(request) {
  const { pathname } = new URL(request.url, `http://localhost:${PORT}`);
  const match = /^\/api\/orders(?:\/(\d+)(\/status)?)?$/.exec(pathname);
  if (match === null) return fail(404, 'Nincs ilyen cím.');

  const [, id, statusPart] = match;
  if (id === undefined) {
    if (request.method === 'GET') return ok(orders);
    if (request.method === 'POST') return create(await readJson(request));
    return fail(405, 'Ez a művelet itt nem lehetséges.');
  }

  const order = orders.find((candidate) => candidate.id === Number(id));
  if (order === undefined) return fail(404, 'Nincs ilyen munkalap.');
  if (statusPart !== undefined) {
    return request.method === 'PUT'
      ? changeStatus(order, await readJson(request))
      : fail(405, 'Ez a művelet itt nem lehetséges.');
  }
  if (request.method === 'GET') return ok(order);
  if (request.method === 'PUT') return update(order, await readJson(request));
  if (request.method === 'DELETE') return remove(order);
  return fail(405, 'Ez a művelet itt nem lehetséges.');
}

createServer(async (request, response) => {
  const { status, body } = await answer(request);
  await new Promise((resolve) => setTimeout(resolve, DELAY_MS));
  console.log(`${request.method} ${request.url} → ${status}`);
  response.writeHead(status, { 'Content-Type': 'application/json; charset=utf-8' });
  response.end(status === 204 ? undefined : JSON.stringify(body));
}).listen(PORT, () => console.log(`A kiszolgáló fut: http://localhost:${PORT}/api/orders`));
