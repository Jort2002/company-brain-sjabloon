---
name: brain-opzetten
description: Interviewt de gebruiker over het bedrijf en vult daarmee CLAUDE.md in, past de mappen aan en zet de koppelingen in de tabel. Gebruik bij "zet de brain op", "vul CLAUDE.md in", "/brain-opzetten", of als CLAUDE.md nog [blokhaken] bevat.
---

# Brain opzetten

Van een kaal sjabloon naar een `CLAUDE.md` die over jullie bedrijf gaat. Jij stelt de vragen, de gebruiker praat, jij schrijft.

## Stappen

**1. Lees eerst**

Lees `CLAUDE.md`, `README.md` en `Sales/CLAUDE.md`. Kijk welke koppen nog `[blokhaken]` bevatten. Is alles al ingevuld, zeg dat en vraag wat er moet veranderen.

**2. Interview, één kop tegelijk**

Stel per kop twee of drie vragen, niet alles tegelijk. Volgorde:

1. **Over het bedrijf:** wat verkopen jullie, aan wie, hoe komt het bij de klant, hoe ver zijn jullie, welke tools gebruiken jullie.
2. **Team:** wie werkt erin, wie gaat waarover, hoe heet iedereen in de takentool.
3. **Structuur:** kloppen de mappen (`Organisatie`, `Overleg`, `Product`, `Sales`, `Marketing`), of werkt jullie bedrijf anders? Een bureau heeft misschien `Klanten/` en `Projecten/` nodig, een webshop `Inkoop/`.
4. **Koppelingen:** welke van de vijf bronnen (mail, overleg, chat, KPI's, gesprekken) willen ze nu aanzetten, en welke tools zijn dat?
5. **Wat hier niet in hoort:** is er iets gevoeligs in jullie branche dat er nog bij moet?
6. **Voor de agent:** hoe willen ze dat je praat? Kort, formeel, Engels?

Vraag door als een antwoord vaag is ("we doen software" is geen antwoord). Verzin niets: wat de gebruiker niet weet, laat je als `[blokhaken]` staan en noem je aan het eind.

**3. Schrijf**

- Vul `CLAUDE.md` in en haal de commentaarblokken weg bij de koppen die klaar zijn.
- Hernoem of maak mappen als de structuur anders is, met een korte `README.md` per map. Werk de tabel in `CLAUDE.md` bij.
- Pas `Sales/CLAUDE.md` aan, of stel voor hem weg te halen als sales geen eigen afspraken nodig heeft.
- Wordt een bron niet gebruikt, haal dan de regel uit de tabel Koppelingen. De bijbehorende skill mag blijven staan.

**4. Laat zien en commit**

Laat de nieuwe `CLAUDE.md` zien en vraag of het klopt. Na akkoord:

```bash
git add CLAUDE.md Sales/CLAUDE.md <nieuwe of hernoemde mappen>
git commit -m "Brain opgezet: CLAUDE.md ingevuld"
git push
```

Is dit de eerste keer dat de gebruiker met git werkt, leg dan in één zin uit wat je deed: de wijzigingen zijn opgeslagen en staan nu ook op GitHub.

**5. Wijs de volgende stap aan**

Zeg welke koppeling het snelst iets oplevert. Meestal is dat mail: een adres aanmaken kost een paar minuten en de eerste doorgestuurde mail laat meteen zien hoe het werkt. Zie stap 4 in `README.md`.

## Grenzen

- Vraag niet naar wachtwoorden, sleutels of tokens, en schrijf ze nergens op. Die horen in `.env`.
- Vraag niet naar privégegevens van teamleden. Een naam en een rol is genoeg.
