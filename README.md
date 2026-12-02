# Company brain: in drie kwartier opgezet

Eén map met alles wat jullie bedrijf weet, als platte tekst in git. Claude Code werkt in die map mee en kent jullie bedrijf daardoor zonder dat je iets opnieuw uitlegt. Zodra je de koppelingen aanzet, komen mail, overleggen, chat, cijfers en gesprekken er automatisch in binnen.

Dit is het sjabloon waarmee wij bij Ajora begonnen, kaal gemaakt. Wat hieronder staat, gebruiken we zelf elke dag. Stap 1 tot en met 4 kosten samen ongeveer drie kwartier, ook als je nog nooit een terminal hebt geopend. De koppelingen daarna doe je een voor een, wanneer je eraan toe bent.

## Hoe het werkt

**Een company brain** is een map met tekstbestanden over jullie bedrijf: werkafspraken, besluiten, wat klanten zeggen, de stand van de cijfers. Het hele team deelt dezelfde map.

**Claude Code** is de AI-assistent van Anthropic die bestanden kan lezen en schrijven. Start je hem in deze map, dan kan hij alles in de map lezen. Vraag je "wat hebben we met de notaris afgesproken?", dan zoekt hij het op en antwoordt met de bron erbij.

**Waarom platte tekst in git?** Gewone tekstbestanden (`.md`) kan iedereen lezen, mens en AI, met elk programma. Git is het programma waarmee programmeurs hun code bijhouden: het bewaart elke versie van elk bestand, dus niets raakt kwijt. GitHub is de plek online waar die map staat, zodat het hele team dezelfde stand heeft.

**`CLAUDE.md`** leest Claude aan het begin van elke sessie. Daarin staat wat jullie bedrijf doet, wie wie is, welke mappen er zijn en welke regels gelden. Hoe beter dit bestand, hoe minder je ooit hoeft uit te leggen. Een submap mag een eigen `CLAUDE.md` hebben met regels die alleen daar gelden.

**`Inbox/`** is de wachtrij. Alles wat automatisch binnenkomt, landt eerst daar. Eens per week sorteer je hem leeg: wat ertoe doet naar een vaste plek of een taak, de rest weg.

**Een skill** is een uitgeschreven werkwijze in `.claude/skills/`. Je start hem door `/` en de naam te typen, bijvoorbeeld `/mail-verwerken`. Typ alleen `/` en je ziet ze allemaal. Een skill hoeft niet: je kunt ook gewoon in gewone zinnen vragen wat je wilt.

## Een dag ermee werken

| Wanneer | Wat er gebeurt | Wat je typt |
|---|---|---|
| Maandag 08:30 | Je wilt weten hoe de cijfers van vorige week waren | `/kpi-stand` |
| 10:15 | Er komt een offerte binnen. Je stuurt hem door naar het mailadres van de brain | `/mail-verwerken` |
| 11:30 | Het teamoverleg is net afgelopen | `/overleg-naar-taken` |
| 14:00 | Je moet een offerte schrijven | "Schrijf een offerte voor een nieuwe klant in de stijl van de vorige" |
| 17:30 | Wat is er vandaag in Slack afgesproken en nergens opgeschreven? | `/losse-eindjes` |
| Vrijdag | Een kwartier de Inbox leeg | `/inbox-triage` |

Andere vragen die je gewoon kunt typen: "Wat hebben we in november besloten over de prijzen?", "Zet in CLAUDE.md dat we klanten altijd met je aanspreken", "Maak van mijn aantekeningen een plan voor volgende week".

## Wat erin zit

```
CLAUDE.md                  wat de agent over jullie bedrijf moet weten (begin hier)
Inbox/                     de wachtrij: alles komt eerst hier binnen
Organisatie/  Overleg/  Product/  Sales/  Marketing/
Sales/CLAUDE.md            voorbeeld van afspraken die alleen in één map gelden
Organisatie/KPI/           jullie belangrijkste cijfers, met een stand per week
.claude/skills/            de werkwijzen, als opdrachten die je met /naam start
.claude/settings.json      rechten en een melding bij het starten van een sessie
.mcp.json  .env.example    de koppelingen, zonder sleutels
```

| Opdracht | Wat het doet |
|---|---|
| `/brain-opzetten` | Stelt je vragen en vult `CLAUDE.md` voor je in |
| `/mail-verwerken` | Doorgestuurde mail wordt een note in `Inbox/` |
| `/overleg-naar-taken` | Transcript van je teamoverleg wordt een note met besluiten, en taken per persoon in je takentool |
| `/losse-eindjes` | Zoekt in Slack wat besproken is en nergens landt |
| `/kpi-stand` | Wekelijkse stand van je cijfers, met wat aandacht nodig heeft |
| `/inbox-triage` | Maakt `Inbox/` leeg: alles naar een vaste plek, een taak, of weg |
| `/gesprekken-ophalen` | Verslagen van je gesprekken in `Inbox/` (stap 6) |

## Wat je nodig hebt

- **Claude Code met een betaald Claude-abonnement.** Claude Code zit in de abonnementen Pro, Max, Team en Enterprise, of je betaalt per gebruik via de Anthropic Console. Het gratis plan van Claude werkt niet.
- **Een GitHub-account.** Gratis, op [github.com](https://github.com). Daar staat je brain, privé.
- **De Terminal (Mac) of PowerShell (Windows).** Die staan al op je computer. Je typt er een paar opdrachten in: alles wat hieronder in een grijs vak staat, plak je daar en dan druk je op Enter.

Liever helemaal geen terminal? Claude Code werkt ook in de desktop-app van Claude en als extensie in VS Code. De stappen hieronder gaan uit van de terminal, omdat die op elke computer hetzelfde werkt.

## Stap 1: installeren (10 minuten)

Je installeert drie dingen: Git (bewaart de versies), de GitHub CLI (regelt het inloggen bij GitHub) en Claude Code.

**Op een Mac**

1. Druk op `Cmd` + `spatie`, typ `Terminal` en druk op Enter. Er opent een venster waarin je opdrachten kunt typen.
2. Typ dit en druk op Enter:

   ```bash
   git --version
   ```

   Vraagt je Mac om "ontwikkelaarstools" te installeren? Klik op Installeer en wacht tot het klaar is. Zie je meteen een versienummer, dan staat Git er al op.
3. Ga naar [cli.github.com](https://cli.github.com), klik op de downloadknop voor Mac en open het bestand. Volg de installatie.
4. Installeer Claude Code:

   ```bash
   curl -fsSL https://claude.ai/install.sh | bash
   ```

**Op Windows**

1. Klik op Start, typ `PowerShell` en druk op Enter.
2. Plak deze drie regels een voor een, en druk na elke regel op Enter:

   ```powershell
   winget install --id Git.Git -e
   winget install --id GitHub.cli -e
   irm https://claude.ai/install.ps1 | iex
   ```

   Git eerst: Claude Code gebruikt Git op Windows, ook voor de scripts in `.bin/`.

**Controleren:** sluit het venster, open een nieuw en typ `claude --version`. Zie je een versienummer, dan staat alles erop. Krijg je "command not found" of "wordt niet herkend", sluit het venster dan nog een keer en probeer het opnieuw.

De officiële uitleg van Claude Code, ook voor andere manieren van installeren, staat op [code.claude.com/docs](https://code.claude.com/docs/en/setup).

## Stap 2: je eigen kopie maken (5 minuten)

Deze map gaat over jullie bedrijf en hoort nooit openbaar te staan. De opdracht hieronder maakt daarom een **privé** kopie.

1. Log in bij GitHub:

   ```bash
   gh auth login
   ```

   Druk bij elke vraag op Enter. Daarna opent je browser: log in bij GitHub en neem de code over die in de terminal staat. Dit hoeft maar één keer.
2. Maak je kopie, in de map Documenten:

   ```bash
   cd Documents
   gh repo create jullie-brain --private --clone --template Jort2002/company-brain-sjabloon
   ```

Er staat nu een map `jullie-brain` in Documenten, en een privé kopie op je GitHub. Kies gerust een andere naam dan `jullie-brain`; gebruik die naam dan ook in de stappen hieronder.

**Liever via de website?** Ga naar [github.com/Jort2002/company-brain-sjabloon](https://github.com/Jort2002/company-brain-sjabloon), klik op **Use this template**, kies **Private**, en haal hem daarna binnen met `gh repo clone jouw-account/jullie-brain`.

## Stap 3: de eerste keer starten (10 minuten)

1. Ga in de terminal naar je map en start Claude Code:

   ```bash
   cd Documents/jullie-brain
   claude
   ```

2. De eerste keer opent je browser: log in met je Claude-account. Dat hoeft maar één keer.
3. Claude Code vraagt of je deze map vertrouwt, en of je de koppelingen uit `.mcp.json` wilt gebruiken. Kies twee keer ja: anders draaien de melding bij het starten en de mailkoppeling niet. Dat `agentmail` als mislukt staat tot je stap 4 doet, is normaal.
4. Typ:

   ```
   /brain-opzetten
   ```

Claude stelt je per kop een paar vragen en schrijft `CLAUDE.md` voor je. Je kunt het ook zelf invullen: per kop staat uitgelegd wat erin hoort.

Hier zit de meeste waarde. Hoe beter `CLAUDE.md`, hoe minder je de agent ooit hoeft uit te leggen.

Stoppen doe je met `/exit`. De volgende keer open je de terminal en typ je dezelfde twee regels: `cd Documents/jullie-brain` en `claude`.

## Stap 4: een mailadres voor de brain (een kwartier)

1. Maak een inbox aan op [AgentMail](https://agentmail.to), bijvoorbeeld `jullie-brain@agentmail.to`, en daarna een API-sleutel.
2. Vraag Claude: "Maak een .env aan uit .env.example." Typ daarna `/exit` en open het bestand zelf: `open -e .env` op een Mac (opent TextEdit), `notepad .env` op Windows. Vul achter `AGENTMAIL_API_KEY=` je sleutel in en achter `BRAIN_INBOX=` het adres, en sla op. Plak de sleutel nooit in de chat met Claude; `.env` blijft op je eigen computer.
3. Zet het adres in `CLAUDE.md` onder Koppelingen, of vraag Claude dat te doen.
4. Stuur een mail door naar dat adres. Start Claude opnieuw met `claude` en typ `/mail-verwerken`.

Even later staat de mail als note in `Inbox/`.

Liever geen extra dienst? Dan kan het ook met een label in Gmail of Outlook en de connector van Claude. De skill werkt hetzelfde, alleen de tools heten anders.

Bij het starten van elke sessie meldt `.bin/status.sh` voortaan of je moet bijwerken, en hoeveel mail en inbox-items er wachten.

## Stap 5: koppel je tools (wanneer je eraan toe bent)

Elke koppeling is een losse stap. Begin met wat je het meest gebruikt.

- **Slack, Linear, PostHog, GitHub:** typ `/plugin` in Claude Code en installeer ze uit de officiële marketplace. Ieder logt zelf in. Gebruik je Teams, Asana, Jira of Stripe: de meeste tools hebben inmiddels een eigen MCP-koppeling.
- **Teamoverleg:** neem het overleg op met een tool die een transcript levert, en draai daarna `/overleg-naar-taken`. Zet de namen uit je takentool in de tabel Team in `CLAUDE.md`, dan komen de taken bij de juiste persoon.
- **KPI's:** vul `Organisatie/KPI/definities.md` in met drie tot zes cijfers en waar ze vandaan komen. Daarna elke maandag `/kpi-stand`.
- **Inbox-kwartier:** eens per week `/inbox-triage`. Zet het in de agenda; zonder dat ritueel loopt de inbox vol.

## Stap 6: je gesprekken erin

De meeste kennis van een bedrijf zit in gesprekken: met klanten, met leads, met elkaar. Die worden meestal nergens vastgelegd. Zonder gesprekken weet je brain alleen wat iemand de moeite vond om te typen.

Wij gebruiken daarvoor Ajora. Ajora legt je telefoongesprekken automatisch vast, inkomend en uitgaand, op je eigen nummer. Ook je online meetings in Teams, Meet en Zoom, en gesprekken aan tafel. Een paar minuten na afloop staat er een verslag met actiepunten klaar, en via de MCP-koppeling leest Claude die verslagen mee.

1. Maak een account op [ajora.io](https://ajora.io/?utm_source=brain-sjabloon&utm_medium=referral&utm_campaign=workflow-jort). Proberen kan 7 dagen met 60 belminuten, zonder betaalgegevens, en de koppeling werkt daar al in.
2. Stop Claude met `/exit` en typ in de Terminal, in je brain-map:

   ```bash
   claude mcp add --transport http --scope project ajora https://debrief.ajora.io/api/mcp
   ```

3. Start `claude`, typ `/mcp`, kies `ajora` en log in. Je keurt zelf goed wat Claude mag zien. Transcripten staan standaard uit; zet ze aan als `/overleg-naar-taken` je overleggen uit Ajora moet lezen. Claude leest een transcript dan alleen om de note te schrijven: in de map komen samenvatting, besluiten en taken, nooit het transcript zelf.
4. Typ `/gesprekken-ophalen`. Je zakelijke gesprekken staan daarna als note in `Inbox/`.

De koppeling kan alleen lezen. Hoe hij werkt en wat Claude wel en niet ziet: [Ajora koppelen aan Claude](https://ajora.io/blog/ajora-mcp-claude-chatgpt/?utm_source=brain-sjabloon&utm_medium=referral&utm_campaign=workflow-jort).

## Met z'n allen

- Nodig je team uit op GitHub (je repository, Settings, Collaborators). Ieder doet daarna stap 1, `gh auth login`, en haalt de map binnen met `gh repo clone jouw-account/jullie-brain`. Iedereen heeft een eigen `.env`.
- Werk aan het begin van een sessie bij en zet je werk aan het eind op GitHub. Je hoeft de git-opdrachten niet te kennen: zeg "haal de laatste versie op" en "zet mijn wijzigingen op GitHub".
- Elke keer dat je de agent corrigeert, is een kandidaat voor een regel in `CLAUDE.md` onder "Voor de agent". Zo wordt hij elke week beter.

## Vastgelopen?

Vraag het Claude zelf. Deze README staat in de map, dus hij weet hoe dit sjabloon werkt. Typ bijvoorbeeld: "Ik zit vast bij stap 4, wat moet ik doen?"

## Later: automatisch laten draaien

Een skill kan ook zonder dat iemand meekijkt draaien, bijvoorbeeld `/losse-eindjes` elke dag om 18:00 of `/kpi-stand` op maandagochtend, met `claude -p` vanuit cron, launchd of de taakplanner. Geef zo'n run dan alleen de tools die hij nodig heeft (`--allowedTools`), verbied schrijven (`--disallowedTools "Write" "Edit"`), en laat hem een voorstel in een kanaal posten in plaats van zelf taken aan te maken. Verwerken doe je daarna in een gewone sessie.

## Wat er nooit in hoort

Secrets, klantdata, transcripten en persoonlijke notes. Het staat ook in `CLAUDE.md`, maar het is belangrijk genoeg om twee keer te zeggen: wat eenmaal in git staat, krijg je er nooit meer helemaal uit.
