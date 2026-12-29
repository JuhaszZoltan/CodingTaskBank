// A verseny dobogósai 1925-től 2020-ig, a verseny sorszáma szerint
const editions = [
  {
    number: 1,
    podium: [
      { name: "Jerzsabek Károly", country: "HUN", time: "22:10:36" },
      { name: "Ladányi Gedeon", country: "HUN", time: "+6 p 5 mp" },
      { name: "Bouska II. József", country: "HUN", time: "+20 p 33 mp" },
    ],
  },
  {
    number: 2,
    podium: [
      { name: "Vida László", country: "HUN", time: "20:05:25" },
      { name: "Hölczl Károly", country: "HUN", time: "+13 p 25 mp" },
      { name: "Bouska I.", country: "HUN", time: "+13 p 54 mp" },
    ],
  },
  {
    number: 3,
    podium: [
      { name: "Vida László", country: "HUN", time: "30:36:17" },
      { name: "Huszka Dezső", country: "HUN", time: "+19 p 3 mp" },
      { name: "Hugyecz Károly", country: "HUN", time: "+28 p 7 mp" },
    ],
  },
  {
    number: 4,
    podium: [
      { name: "Oskar Thierbach", country: "GER", time: "21:31:33" },
      { name: "Jálics Béla", country: "HUN", time: "+14 p 20 mp" },
      { name: "Istenes János", country: "HUN", time: "+15 p 40 mp" },
    ],
  },
  {
    number: 5,
    podium: [
      { name: "Vasco Bergamaschi", country: "ITA", time: "36:29:44" },
      { name: "Peck János", country: "HUN", time: "+5 p 20 mp" },
      { name: "Minasso", country: "ITA", time: "+25 p 20 mp" },
    ],
  },
  {
    number: 6,
    podium: [
      { name: "Liszkay István", country: "HUN", time: "38:10:16" },
      { name: "Nemess István", country: "HUN", time: "+32 p 35 mp" },
      { name: "Segato", country: "ITA", time: "+34 p 38 mp" },
    ],
  },
  {
    number: 7,
    podium: [
      { name: "Vitéz József", country: "HUN", time: "38:01:41" },
      { name: "Nemess István", country: "HUN", time: "+1 p 5 mp" },
      { name: "Carlotti", country: "ITA", time: "+6 p 58 mp" },
    ],
  },
  {
    number: 8,
    podium: [
      { name: "Kurt Stettler", country: "SUI", time: "36:24:22" },
      { name: "Martin", country: "SUI", time: "+8 p 17 mp" },
      { name: "Orczán László", country: "HUN", time: "+12 p 20 mp" },
    ],
  },
  {
    number: 9,
    podium: [
      { name: "Szenes Károly", country: "HUN", time: "33:15:41" },
      { name: "Liszkay István", country: "HUN", time: "+1 p 25 mp" },
      { name: "Mádl Béla", country: "HUN", time: "+2 p 4 mp" },
    ],
  },
  {
    number: 10,
    podium: [
      { name: "Németh Károly", country: "HUN", time: "40:26:37" },
      { name: "Éles Ferenc", country: "HUN", time: "+9 p 51 mp" },
      { name: "Adorján István", country: "HUN", time: "+10 p 47 mp" },
    ],
  },
  {
    number: 11,
    podium: [
      { name: "Anton Strakati", country: "AUT", time: "33:45:23" },
      { name: "Wasiliewski", country: "POL", time: "+1 mp" },
      { name: "Szalay Antal", country: "HUN", time: "+5 mp" },
    ],
  },
  {
    number: 12,
    podium: [
      { name: "Barvik Ferenc", country: "HUN", time: "18:26:29" },
      { name: "Gere Gyula", country: "HUN", time: "+2 mp" },
      { name: "Irházi Mihály", country: "HUN", time: "+9 mp" },
    ],
  },
  {
    number: 13,
    podium: [
      { name: "Liszkay István", country: "HUN", time: "14:44:09" },
      { name: "Gere Gyula", country: "HUN", time: "+2 mp" },
      { name: "Lakatos", country: "HUN", time: "+2 mp" },
    ],
  },
  {
    number: 14,
    podium: [
      { name: "Andre Labeylie", country: "FRA", time: "31:23:33" },
      { name: "Lauscha", country: "AUT", time: "+10 p 1 mp" },
      { name: "Bourgeteau", country: "FRA", time: "+15 p 2 mp" },
    ],
  },
  {
    number: 15,
    podium: [
      { name: "Kis-Dala József", country: "HUN", time: "26:40:41" },
      { name: "Bartusek Béla", country: "HUN", time: "+9 p 26 mp" },
      { name: "Bencze Márton", country: "HUN", time: "+11 p 36 mp" },
    ],
  },
  {
    number: 16,
    podium: [
      { name: "Török Győző", country: "HUN", time: "29:48:11" },
      { name: "Albert József", country: "HUN", time: "+4 p 34 mp" },
      { name: "Szabó Lajos", country: "HUN", time: "+10 p 32 mp" },
    ],
  },
  {
    number: 17,
    podium: [
      { name: "Török Győző", country: "HUN", time: "39:08:03" },
      { name: "Károlyi", country: "HUN", time: "+5 p 54 mp" },
      { name: "Bende János", country: "HUN", time: "+19 p 13 mp" },
    ],
  },
  {
    number: 18,
    podium: [
      { name: "Adolf Christian", country: "AUT", time: "35:22:06" },
      { name: "Juszkó János", country: "HUN", time: "+4 p 2 mp" },
      { name: "Horváth Ferenc", country: "HUN", time: "+4 p 43 mp" },
    ],
  },
  {
    number: 19,
    podium: [
      { name: "Mészáros András", country: "HUN", time: "22:49:58" },
      { name: "Höhne", country: "GDR", time: "+20 mp" },
      { name: "Juszkó János", country: "HUN", time: "+2 p 54 mp" },
    ],
  },
  {
    number: 20,
    podium: [
      { name: "Stámusz Ferenc", country: "HUN", time: "28:18:20" },
      { name: "Juhász Béla", country: "HUN", time: "+42 mp" },
      { name: "Dévay András", country: "HUN", time: "+1 p 19 mp" },
    ],
  },
  {
    number: 21,
    podium: [
      { name: "Mahó László", country: "HUN", time: "23:01:54" },
      { name: "Balaskó György", country: "HUN", time: "+1 p 56 mp" },
      { name: "Juszkó János", country: "HUN", time: "+3 p 25 mp" },
    ],
  },
  {
    number: 22,
    podium: [
      { name: "Jens Dittmann", country: "GER", time: "23:40:58" },
      { name: "Kovács Gábor", country: "HUN", time: "+16 mp" },
      { name: "Dominique Perras", country: "FRA", time: "+17 mp" },
    ],
  },
  {
    number: 23,
    podium: [
      { name: "Wolfgang Kotzmann", country: "AUT", time: "26:42:33" },
      { name: "Klimenko", country: "UKR", time: "+1 p 22 mp" },
      { name: "Lauk", country: "UKR", time: "+1 p 57 mp" },
    ],
  },
  {
    number: 24,
    podium: [
      { name: "Szergej Ivanov", country: "RUS", time: "25:13:28" },
      { name: "Kaveckij", country: "BLR", time: "+1 p 54 mp" },
      { name: "Jens Dittmann", country: "GER", time: "+2 p 13 mp" },
    ],
  },
  {
    number: 25,
    podium: [
      { name: "Andrej Tolomanov", country: "UKR", time: "20:09:06" },
      { name: "Istlstekker János", country: "HUN", time: "+5 mp" },
      { name: "Eisenkrammer Károly", country: "HUN", time: "+15 mp" },
    ],
  },
  {
    number: 26,
    podium: [
      { name: "Bebtó Zoltán", country: "HUN", time: "21:28:55" },
      { name: "Zajac", country: "UKR", time: "+10 mp" },
      { name: "Rohtmer Balázs", country: "HUN", time: "+12 mp" },
    ],
  },
  {
    number: 27,
    podium: [
      { name: "Alekszandr Rotar", country: "UKR", time: "27:16:24" },
      { name: "Nazarenko", country: "UKR", time: "+51 mp" },
      { name: "Eisenkrammer Károly", country: "HUN", time: "+1 p 25 mp" },
    ],
  },
  {
    number: 28,
    podium: [
      { name: "Mikos Rnyakovics", country: "YUG", time: "14:26:18" },
      { name: "Nagy Róbert", country: "SVK", time: "+23 mp" },
      { name: "Bronis", country: "SVK", time: "+23 mp" },
    ],
  },
  {
    number: 29,
    podium: [
      { name: "Vanik Zoltán", country: "HUN", time: "14:31:23" },
      { name: "Faltynek", country: "CZE", time: "+15 mp" },
      { name: "Blahut", country: "CZE", time: "+17 mp" },
    ],
  },
  {
    number: 30,
    podium: [
      { name: "Remák Zoltán", country: "SVK", time: "19:57:54" },
      { name: "Jurco", country: "SVK", time: "+1 p 4 mp" },
      { name: "Sowinski", country: "POL", time: "+3 p 1 mp" },
    ],
  },
  {
    number: 31,
    podium: [
      { name: "Remák Zoltán", country: "SVK", time: "20:03:26" },
      { name: "Phillip Thuaux", country: "AUS", time: "+2 p 6 mp" },
      { name: "Martin Prazdnovsky", country: "SVK", time: "+2 p 23 mp" },
    ],
  },
  {
    number: 32,
    podium: [
      { name: "Lengyel Tamás", country: "HUN", time: "16:52:23" },
      { name: "Martin Prazdnovsky", country: "SVK", time: "+45 mp" },
      { name: "Glen Chadwick", country: "AUS", time: "+1 p 53 mp" },
    ],
  },
  {
    number: 33,
    podium: [
      { name: "Martin Riska", country: "CZE", time: "14:03:54" },
      { name: "Remák Zoltán", country: "SVK", time: "+25 mp" },
      { name: "Szekeres Csaba", country: "HUN", time: "+3 p 8 mp" },
    ],
  },
  {
    number: 34,
    podium: [
      { name: "Andrew Bradley", country: "AUT", time: "20:17:19" },
      { name: "Miroslav Keliar", country: "SVK", time: "+3 p 0 mp" },
      { name: "Stefan Pöll", country: "AUT", time: "+3 p 6 mp" },
    ],
  },
  {
    number: 35,
    podium: [
      { name: "Hans Bloks", country: "NED", time: "20:29:22" },
      { name: "Vladimir Kerkez", country: "SLO", time: "+16 mp" },
      { name: "Ivan Stevic", country: "SRB", time: "+34 mp" },
    ],
  },
  {
    number: 36,
    podium: [
      { name: "Tom Thill", country: "LUX", time: "15:31:02" },
      { name: "Andi Bajc", country: "SLO", time: "+44 mp" },
      { name: "James Early", country: "NZL", time: "+1 p 51 mp" },
    ],
  },
  {
    number: 37,
    podium: [
      { name: "Mihkel Raim", country: "EST", time: "16:34:50" },
      { name: "Oleksandr Polivoda", country: "UKR", time: "+18 mp" },
      { name: "Daniel Turek", country: "CZE", time: "+20 mp" },
    ],
  },
  {
    number: 38,
    podium: [
      { name: "Daniel Jaramillo", country: "COL", time: "13:53:43" },
      { name: "Peák Barnabás", country: "HUN", time: "+2 mp" },
      { name: "Tadej Pogacar", country: "SLO", time: "+7 mp" },
    ],
  },
  {
    number: 39,
    podium: [
      { name: "Manuel Belletti", country: "ITA", time: "19:21:07" },
      { name: "Kamil Malecki", country: "POL", time: "+7 mp" },
      { name: "Paolo Toto", country: "ITA", time: "+8 mp" },
    ],
  },
  {
    number: 40,
    podium: [
      { name: "Krists Neilands", country: "LAT", time: "21:12:00" },
      { name: "Dina Márton", country: "HUN", time: "+1 p 22 mp" },
      { name: "Valter Attila", country: "HUN", time: "+1 p 26 mp" },
    ],
  },
  {
    number: 41,
    podium: [
      { name: "Valter Attila", country: "HUN", time: "18:45:55" },
      { name: "Quinn Simmons", country: "USA", time: "+12 mp" },
      { name: "Damien Howson", country: "AUS", time: "+16 mp" },
    ],
  },
];
