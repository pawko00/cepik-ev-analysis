# Sources for `dw.make_fix`

Evidence for the makes assigned to cars registered in CEPiK without a make
(see [`sql/02_make_fix.sql`](../sql/02_make_fix.sql)).

For each make: what our data shows (cars, average curb weight, first registration year)
and what independent sources confirm. A mapping is accepted when the model is sold under
that make and the dates and specs match our data.

Sources were collected on 2026-11-18. ✅ = matches our data, ➖ = not checked in a source.

---

## LEAPMOTOR – T03, B03X, B05, B10, C10

| model | cars | avg weight | from | check |
|---|---|---|---|---|
| T03 | 1,747 | 1,176 kg | 2024 | ✅ curb weight 1,175 kg |
| B10 | 957 | 1,834 kg | 2025 | ✅ curb weight 1,780–1,845 kg |
| C10 | 382 | 1,999 kg | 2025 | ➖ weight; on sale in Poland since 2024 |
| B05 | 56 | 1,780 kg | 2026 | ➖ weight; Polish price list for 2026 |
| B03X | 43 | 1,541 kg | 2026 | ✅ 145 kW motor (our avg power: 145 kW), EU orders from July 2026 |

- Orders for T03 and C10 open in Poland (Stellantis press release):
  <https://www.media.stellantis.com/pl-pl/leapmotor/press/leapmotor-international-otwiera-zamowienia-w-polsce-na-przystepne-cenowo-bogato-wyposazone-i-zaawansowane-technologicznie-pojazdy-elektryczne-miejski-samochod-t03-i-suv-a-c10>
- T03 curb weight: <https://autotijd.be/en/weight/leapmotor/t03>
- B10 Polish price and curb weight: <https://www.otomoto.pl/news/leapmotor-b10-cena-w-polsce-oml>
- B05 Polish price: <https://autoblog.spidersweb.pl/leapmotor-b05-2026-cena-polska>
- B03X European launch, 145 kW: <https://www.automotiveworld.com/news/leapmotor-opens-b03x-orders-in-europe-from-e24900/>

## CUPRA – BORN, TAVASCAN, RAVAL

| model | cars | avg weight | from | check |
|---|---|---|---|---|
| BORN (9 spellings) | 606 | 1,772–1,982 kg | 2021 | ➖ weight; sold in Poland as Cupra |
| TAVASCAN | 723 | 2,172 kg | 2024 | ➖ weight; Polish prices published |
| RAVAL 155KW / 166KW | 100 | 1,562–1,588 kg | 2026 | ✅ 155 kW and 166 kW versions, premiered April 2026 |

Cupra is a separate brand (formerly part of SEAT) – this is why the make is missing.

- Born in a Polish EV catalogue: <https://elektromobilni.pl/katalog-samochodow/samochody-elektryczne/cupra/born/>
- Tavascan Polish prices: <https://elektromobilni.pl/tavascan-ma-juz-polskie-ceny-ile-kosztuje-rywal-forda-mustanga-mach-e-i-tesli-model-y/>
- Raval premiere and versions: <https://evkx.net/pl/articles/cupra/raval-world-premiere/>,
  <https://elektromobilni.pl/katalog-samochodow/samochody-elektryczne/cupra/raval/>

## OMODA, JAECOO – OMODA 5 EV, OMODA5 EV, JAECOO5 EV

| model | cars | avg weight | from | check |
|---|---|---|---|---|
| OMODA 5 EV + OMODA5 EV | 682 | 1,710 kg | 2024 | ✅ sold in Poland as Omoda E5 |
| JAECOO5 EV | 134 | 1,709 kg | 2025 | ✅ Jaecoo E5 curb weight 1,690–1,710 kg |

Both brands belong to Chery and share a platform, so similar weights are expected.

- Omoda 5 and Jaecoo 5 Polish launch: <https://www.auto-swiat.pl/wiadomosci/aktualnosci/co-to-za-suv-y-omoda-5-i-jaecoo-5-znamy-polskie-ceny-silniki-i-spalanie/p0tl3yy>
- Jaecoo electric specs: <https://elektromobilni.pl/katalog-samochodow/samochody-elektryczne/jaecoo/>

## XPENG – G6, G9, P7

| model | cars | avg weight | from | check |
|---|---|---|---|---|
| G6 | 208 | 2,150 kg | 2025 | ✅ launched in Poland April 2025 |
| G9 (+ G9 AWD PERFORMANCE) | 300 | 2,359 kg | 2025 | ✅ launched in Poland April 2025 |
| P7 (+ P7I) | 63 | 2,135 kg | 2025 | ✅ launched in Poland April 2025 |

- Xpeng enters Poland with P7, G6 and G9: <https://imagazine.pl/2025/04/03/xpeng-w-polsce-modele-p7-g6-i-g9-oto-co-powinienes-o-nich-wiedziec/embed/>
- Official Xpeng announcement: <https://www.xpeng.com/qa/xpeng-official-launch-in-poland-an-electric-automotive-revolution/>

## GAC – AION V, AION UT, AION Y PLUS, HYPTEC HT

| model | cars | avg weight | from | check |
|---|---|---|---|---|
| AION V | 307 | 1,880 kg | 2025 | ✅ launch model in Poland |
| AION UT | 44 | 1,700 kg | 2026 | ✅ announced for Poland |
| HYPTEC HT | 63 | 2,080 kg | 2025 | ✅ launch model in Poland |
| AION Y PLUS | 7 | 1,750 kg | – | ➖ not checked |

In Europe all these models are sold under the GAC brand (Aion and Hyptec are model names).

- GAC launches in Poland: <https://www.gacgroup.com/en/news/article/gac-launches-in-poland--opening-new-chapter-in-european-market-expansion-181>
- Aion V and UT test: <https://www.auto-swiat.pl/testy/testy-nowych-samochodow/duza-chinska-marka-wchodzi-do-polski-jezdzilem-juz-tymi-samochodami-aionem-v-i-ut/rzq015c>

## XIAOMI – SU7, SU7 MAX, SU7 PRO, SU7 ULTRA, YU7, YU7 MAX, YU7MAX

| model | cars | avg power | check |
|---|---|---|---|
| SU7 ULTRA | 17 | 1,138 kW | ✅ 1,548 hp = 1,138 kW |
| other SU7 / YU7 | 44 | – | ✅ model names unique to Xiaomi |

Not officially sold in Poland (European launch planned for 2027) – these are private imports.

- Xiaomi in Poland from 2027, imports already on sale: <https://www.otomoto.pl/news/od-2027-r-kupisz-auta-xiaomi-w-polsce>
- SU7 Ultra, 1,548 hp: <https://www.auto-swiat.pl/wiadomosci/aktualnosci/auta-xiaomi-trafia-do-europy-najmocniejsze-z-nich-ma-1548-km/6vx7jbn>

## Single models

| model | make | cars | our data | check | source |
|---|---|---|---|---|---|
| AIR | LUCID | 45 | 2,248 kg | ✅ 2,070–2,435 kg | <https://carwiki.de/lucid-air-gewicht/> |
| TORRES EVX | SSANGYONG | 24 | 1,921 kg | ✅ 1,915 kg | <https://elektromobilni.pl/katalog-samochodow/samochody-elektryczne/kgm/torres-evx-kgm/> |
| TGE | MAN | 23 | 100 kW, 2,769 kg | ✅ eTGE: 100 kW motor | <https://www.carscoops.com/2019/10/man-bringing-the-etge-kombi-electric-9-passenger-minivan-to-the-market/> |
| E.GO LIFE (+ FIRST EDITION) | E.GO | 26 | 1,224 kg | ➖ weight; microcar made in Aachen | <https://www.goingelectric.de/wiki/EGO-Life/> |
| U5 | AIWAYS | 14 | 1,802 kg | ⚠️ source: 1,720–1,770 kg, ours ~30 kg higher | <https://pl.driveduel.de/configurator/aiways/u5> |
| E-HS9 (+ PRESIDENT) | HONGQI | 14 | 2,667–2,705 kg | ✅ sold in Poland incl. President version | <https://www.auto-swiat.pl/wiadomosci/aktualnosci/hongqi-juz-w-polsce-znamy-ceny-wszystkich-modeli-chinskiej-marki/xllr1jk> |

TORRES EVX and TGE also appear in CEPiK with makes SSANGYONG and MAN, which supports the mapping.
KGM is the new name of SsangYong; the spelling already used in CEPiK (SSANGYONG) is kept.

---

## Not mapped

| model | cars | why |
|---|---|---|
| `---` | 305 | no model given |
| 500, 600E | 154 | sold as EVs by both Fiat and Abarth |
| E5 | 20 | 1,710 kg matches Omoda E5 / Jaecoo E5 (1,690–1,710 kg), but the name alone can't tell which |
| ET5, ET, ES, N8 | 137 | short codes used by several Chinese makes |
