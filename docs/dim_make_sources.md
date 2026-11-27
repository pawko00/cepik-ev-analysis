# Sources for `dw.dim_make` and `dw.make_to_brand`

Evidence for the less obvious rows in [`sql/03_dim_make.sql`](../sql/03_dim_make.sql).
Well-known brands and owners (VW Group, BMW Group, Stellantis, Toyota, Hyundai...) are not
listed here. Ownership is as of 2026.

Sources were collected on 2026-11-24.

---

## Makes recognized by model (wrong or unusual make in CEPiK)

| CEPiK make | models (cars) | our data | brand | why |
|---|---|---|---|---|
| PROFITRAILER | A290 (45), A390 (11) | 1,497 kg / 2,149 kg, from 2025 / 2026 | ALPINE | Alpine A290 curb weight 1,479 kg (DIN), A390 2,121–2,124 kg; both on sale in Poland from 2025 / 2026 |
| MORAM | ZHIDOU, ZD, D2S (6) | 490–820 kg | ZHIDOU | ZD D2S is a Zhidou microcar, imported to Poland by Electric Vehicles Poland |
| E.WAGNER-UEBERLINGEN | C-ZEN (1) | 815 kg | COURB | C-Zen was made by Courb (Lyon), ~740 kg; company liquidated 2015 |
| ALLIED VEHICLES LTD | EHORIZON RS, HORIZON RE (4) | 1,857–1,914 kg | PEUGEOT | Allied Mobility eHorizon is a wheelchair conversion of the Peugeot e-Rifter |
| MICRO-VETT | FIORINO ELETTRICO (1) | 1,367 kg | FIAT | Italian converter, electric Fiat Fiorino |
| MERCUS | EVITO (5), CRAFTER (1) | ~2,850 kg | MERCEDES-BENZ | Polish bus builder; the Crafter (VW) is accepted as 1 wrong car |
| EL-TRANS | --- / MINI-EL (1) | 340 kg | EL-TRANS | El Trans A/S (Randers, DK) made the Mini-El, later CityEl |

- Alpine A290 weight: <https://autotijd.be/en/weight/alpine/a290>
- Alpine A390 weight: <https://autotijd.be/en/weight/alpine/a390>
- Alpine A390 in Polish showrooms: <https://www.otomoto.pl/news/pachnie-pralpine-a390-ma-polska-cene-pachnie-premium-oml>
- Alpine A290 in Poland: <https://imagazine.pl/2025/06/01/nowe-alpine-a290-juz-w-polsce-pierwsze-jazdy-na-torze-modlin-galeria/>
- ZD D2S in Poland: <https://www.autocentrum.pl/newsy/elektryczny-zd-d2s-debiutuje-na-polskim-rynku-a-co-to-wlasciwie-za-samochod/>
- Courb C-Zen: <https://www.automobile-propre.com/voitures/courb-c-zen/>
- Allied eHorizon (Peugeot e-Rifter): <https://www.alliedmobility.com/car/peugeot-rifter-ehorizon/>
- Micro-Vett: <https://en.wikipedia.org/wiki/Micro-Vett>
- CityEl / Mini-El: <https://en.wikipedia.org/wiki/CityEl>

## Ownership decisions

| brand | brand_country | owner_country | why |
|---|---|---|---|
| SMART | DE | CN | 50:50 JV of Mercedes-Benz and Geely since 2020, HQ in Ningbo, all cars built in China. A tie on paper - CN chosen because the company is run and produces in China |
| LUCID | US | SA | Saudi PIF is the largest shareholder (~45–57% depending on how shares are counted, 2026) |
| MIA | FR | DE | majority owner was German mia electric GmbH; company in receivership 2014 |
| Stellantis brands | various | NL | Stellantis N.V. is registered in the Netherlands |
| VOLVO, POLESTAR, LOTUS | SE / SE / GB | CN | controlled by Geely Holding |
| MG | GB | CN | owned by SAIC Motor |
| JAGUAR | GB | IN | owned by Tata Motors (JLR) |
| LEAPMOTOR | CN | CN | Stellantis holds a minority stake (~21%), control stays with Leapmotor |
| E.GO | DE | DE | liquidated 2024, owner_group NULL |

- smart JV: <https://insideevs.com/news/391799/mercedes-benz-geely-jv-smart/>
- Lucid and PIF: <https://thenationalnews.com/business/markets/2026/07/29/saudi-prince-alwaleed-buys-1295m-stake-in-lucid-as-ev-maker-seeks-confidence-boost>
- Mia electric: <https://en.wikipedia.org/wiki/Mia_electric>
- e.GO liquidation: <https://www.electrive.com/2024/03/11/german-ev-manufacturer-e-go-slips-into-insolvency-again>

## Not verified in a source

- MERCUS: no source found that confirms its eVito conversions; mapping is based on the models.
- ZHIDOU owner: older sources say the plant belonged to Geely; current owner unclear, so owner_group is NULL.
