// Kész kiszolgáló a Levendulaszüret feladathoz. Indítás: node server.mjs
// Csak a memóriában tárol: ha leállítod, minden visszaáll a kezdőállapotra.
import { createServer } from 'node:http';

const PORT = 3000;
const DELAY_MS = 400;
const MAX_PEOPLE = 6;

// A szüretek mindig a következő június végére és július elejére esnek.
const today = new Date();
const YEAR = today.getMonth() < 5 ? today.getFullYear() : today.getFullYear() + 1;

function startsAt(days, hour) {
  return new Date(YEAR, 5, 19 + days, hour).toISOString();
}

const slots = [
  {
    id: 1,
    fieldName: 'Alsó sor',
    startsAt: startsAt(12, 9),
    capacity: 12,
    freePlaces: 5,
    pricePerPerson: 2800,
    description: 'Sík terep, babakocsival is járható. A sorok mellett árnyékos pihenő van.',
    meetingPoint: 'a kék kapunál',
  },
  {
    id: 2,
    fieldName: 'Dombtető',
    startsAt: startsAt(5, 7),
    capacity: 8,
    freePlaces: 2,
    pricePerPerson: 3400,
    description: 'Kora reggeli szüret kilátással. Az út tíz perc séta fölfelé, zárt cipőben gyere.',
    meetingPoint: 'a présház előtt',
  },
  {
    id: 3,
    fieldName: 'Méhes melletti tábla',
    startsAt: startsAt(5, 17),
    capacity: 10,
    freePlaces: 0,
    pricePerPerson: 3100,
    description: 'Délutáni szüret, a végén mézkóstolóval. Méhszúrásra érzékenyeknek nem ajánljuk.',
    meetingPoint: 'a présház előtt',
  },
  {
    id: 4,
    fieldName: 'Alsó sor',
    startsAt: startsAt(19, 9),
    capacity: 12,
    freePlaces: 12,
    pricePerPerson: 2800,
    description: 'Sík terep, babakocsival is járható. A sorok mellett árnyékos pihenő van.',
    meetingPoint: 'a kék kapunál',
  },
  {
    id: 5,
    fieldName: 'Régi kert',
    startsAt: startsAt(8, 18),
    capacity: 6,
    freePlaces: 1,
    pricePerPerson: 4200,
    description: 'Kis csoportos esti szüret, utána lepárlási bemutató.',
    meetingPoint: 'a lepárló ajtajánál',
  },
];
let nextBookingId = 1001;

const text = (value) => (typeof value === 'string' ? value.trim() : '');

function listSlots() {
  return { status: 200, body: slots.map(({ description, meetingPoint, ...slot }) => slot) };
}

function getSlot(id) {
  const slot = slots.find((candidate) => candidate.id === id);
  return slot === undefined
    ? { status: 404, body: { title: 'Nincs ilyen szüret.' } }
    : { status: 200, body: slot };
}

function addBooking(input) {
  const errors = {};
  const slot = slots.find((candidate) => candidate.id === input?.slotId);
  const name = text(input?.name);
  const email = text(input?.email);
  const people = input?.people;

  if (slot === undefined) errors.slotId = 'Nincs ilyen szüret.';
  if (name.length < 3) errors.name = 'A név legalább 3 betű legyen.';
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) errors.email = 'Ez nem e-mail-cím.';
  if (email.toLowerCase().endsWith('.invalid'))
    errors.email = 'Erre a címre nem tudunk levelet küldeni.';
  if (!Number.isInteger(people) || people < 1 || people > MAX_PEOPLE) {
    errors.people = `1 és ${MAX_PEOPLE} közötti egész számot adj meg.`;
  }
  if (Object.keys(errors).length > 0) {
    return { status: 400, body: { title: 'A foglalás adatai hibásak.', errors } };
  }
  if (slot.freePlaces < people) {
    return {
      status: 409,
      body: { title: `Közben betelt: már csak ${slot.freePlaces} szabad hely van.` },
    };
  }

  slot.freePlaces -= people;
  return {
    status: 201,
    body: {
      id: nextBookingId++,
      slotId: slot.id,
      name,
      people,
      totalPrice: people * slot.pricePerPerson,
    },
  };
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
  const slotId = /^\/api\/slots\/([^/]+)$/.exec(pathname)?.[1];

  if (request.method === 'GET' && pathname === '/api/slots') return listSlots();
  if (request.method === 'GET' && slotId !== undefined) return getSlot(Number(slotId));
  if (request.method === 'POST' && pathname === '/api/bookings')
    return addBooking(await readJson(request));
  return { status: 404, body: { title: 'Nincs ilyen cím.' } };
}

createServer(async (request, response) => {
  const { status, body } = await answer(request);
  await new Promise((resolve) => setTimeout(resolve, DELAY_MS));
  console.log(`${request.method} ${request.url} → ${status}`);
  response.writeHead(status, { 'Content-Type': 'application/json; charset=utf-8' });
  response.end(JSON.stringify(body));
}).listen(PORT, () => console.log(`A kiszolgáló fut: http://localhost:${PORT}/api/slots`));
