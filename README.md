# Company brain: in een halfuur opgezet

Eén map met alles wat jullie bedrijf weet, als platte tekst in git. Claude Code werkt in die map mee en kent jullie bedrijf daardoor zonder dat je iets opnieuw uitlegt. Mail, overleggen, chat, cijfers en gesprekken komen er vanzelf in binnen.

Dit is het sjabloon waarmee wij bij Ajora begonnen, kaal gemaakt. Wat hieronder staat, gebruiken we zelf elke dag. Stap 1 tot en met 3 kosten samen ongeveer een halfuur; de koppelingen daarna doe je een voor een, wanneer je eraan toe bent.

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

De werkwijzen:

| Opdracht | Wat het doet |
|---|---|
| `/brain-opzetten` | Stelt je vragen en vult `CLAUDE.md` voor je in |
| `/mail-verwerken` | Doorgestuurde mail wordt een note in `Inbox/` |
| `/overleg-naar-taken` | Transcript van je teamoverleg wordt een note met besluiten, en taken per persoon in je takentool |
| `/losse-eindjes` | Zoekt in Slack wat besproken is en nergens landt |
| `/kpi-stand` | Wekelijkse stand van je cijfers, met wat aandacht nodig heeft |
| `/inbox-triage` | Maakt `Inbox/` leeg: alles naar een vaste plek, een taak, of weg |
| `/gesprekken-ophalen` | Verslagen van je gesprekken in `Inbox/` (stap 5) |

## Wat je nodig hebt

- **Claude Code**, in de terminal, de desktop-app of VS Code, met een Claude-abonnement.
- **git en een GitHub-account** (of GitLab, Bitbucket). Gebruik je nog nooit git, vraag Claude dan bij stap 1 om je erdoorheen te helpen.

## Stap 1: maak je eigen kopie (2 minuten)

Deze map gaat over jullie bedrijf en hoort nooit openbaar te staan. Maak dus altijd een **privé** repository.

**Kreeg je een link naar GitHub?** Klik op **Use this template**, kies **Private** en clone je nieuwe repository.

**Kreeg je de map zelf?** Hernoem hem, bijvoorbeeld naar `jullie-brain`, en zet hem in git:

```bash
cd jullie-brain
git init && git add . && git commit -m "Brain gestart vanuit sjabloon"
```

Maak op GitHub een lege privé repository aan en koppel hem:

```bash
git branch -M main
git remote add origin https://github.com/<jullie-account>/jullie-brain.git
git push -u origin main
```

Of laat Claude dit voor je doen: open de map in Claude Code en vraag "zet deze map als privé repository op GitHub".

## Stap 2: vul CLAUDE.md in (8 minuten)

Open de map in Claude Code. De eerste keer vraagt Claude Code of je de map vertrouwt en of je de koppelingen uit `.mcp.json` wilt gebruiken. Kies ja: anders draaien de melding bij het starten en de mailkoppeling niet. Dat `agentmail` in `/mcp` als mislukt staat tot je stap 3 doet, is normaal.

Typ daarna:

```
/brain-opzetten
```

Claude stelt je per kop een paar vragen en schrijft `CLAUDE.md` voor je. Je kunt het ook zelf invullen: per kop staat uitgelegd wat erin hoort.

Hier zit de meeste waarde. Hoe beter `CLAUDE.md`, hoe minder je de agent ooit hoeft uit te leggen.

## Stap 3: een mailadres voor de brain (een kwartier)

1. Maak een inbox aan op [AgentMail](https://agentmail.to), bijvoorbeeld `jullie-brain@agentmail.to`, en daarna een API-sleutel.
2. `cp .env.example .env` en vul `AGENTMAIL_API_KEY` en `BRAIN_INBOX` in.
3. Zet het adres in `CLAUDE.md` onder Koppelingen.
4. Stuur een mail door naar dat adres, start een nieuwe sessie en typ `/mail-verwerken`.

Even later staat de mail als note in `Inbox/`.

Liever geen extra dienst? Dan kan het ook met een label in Gmail of Outlook en de connector van Claude. De skill werkt hetzelfde, alleen de tools heten anders.

Bij het starten van elke sessie meldt `.bin/status.sh` voortaan of je moet pullen, en hoeveel mail en inbox-items er wachten.

## Stap 4: koppel je tools (wanneer je eraan toe bent)

Elke koppeling is een losse stap. Begin met wat je het meest gebruikt.

- **Slack, Linear, PostHog, GitHub:** typ `/plugin` in Claude Code en installeer ze uit de officiële marketplace. Ieder logt zelf in. Gebruik je Teams, Asana, Jira of Stripe: de meeste tools hebben inmiddels een eigen MCP-koppeling.
- **Teamoverleg:** neem het overleg op met een tool die een transcript levert, en draai daarna `/overleg-naar-taken`. Zet de namen uit je takentool in de tabel Team in `CLAUDE.md`, dan komen de taken bij de juiste persoon.
- **KPI's:** vul `Organisatie/KPI/definities.md` in met drie tot zes cijfers en waar ze vandaan komen. Daarna elke maandag `/kpi-stand`.
- **Inbox-kwartier:** eens per week `/inbox-triage`. Zet het in de agenda; zonder dat ritueel loopt de inbox vol.

## Stap 5: je gesprekken erin

De meeste kennis van een bedrijf zit in gesprekken: met klanten, met leads, met elkaar. Die komen nergens vanzelf terecht. Zonder gesprekken weet je brain alleen wat iemand de moeite vond om te typen.

Wij gebruiken daarvoor Ajora, dat we zelf bouwen (dus ja, hier zijn we niet neutraal). Ajora legt je telefoongesprekken op je eigen 06 vast, en ook online meetings in Teams, Meet en Zoom en gesprekken aan tafel. Een paar minuten na afloop staat er een verslag met actiepunten klaar. Via de MCP-koppeling leest Claude die verslagen mee.

1. Maak een account op [ajora.io](https://ajora.io/?utm_source=brain-sjabloon&utm_medium=referral&utm_campaign=workflow-jort). De proefperiode duurt 7 dagen met 60 belminuten, zonder betaalgegevens, en de koppeling werkt daar al in.
2. Voeg de koppeling toe aan de brain:

   ```bash
   claude mcp add --transport http --scope project ajora https://debrief.ajora.io/api/mcp
   ```

3. Typ `/mcp` in Claude Code, kies `ajora` en log in. Je keurt zelf goed wat Claude mag zien. Transcripten staan standaard uit; zet ze aan als `/overleg-naar-taken` je overleggen uit Ajora moet lezen.
4. Draai `/gesprekken-ophalen`. Je zakelijke gesprekken staan daarna als note in `Inbox/`.

De koppeling kan alleen lezen. Hoe hij werkt en wat Claude wel en niet ziet: [Ajora koppelen aan Claude](https://ajora.io/blog/ajora-mcp-claude-chatgpt/?utm_source=brain-sjabloon&utm_medium=referral&utm_campaign=workflow-jort).

Gebruik je al een andere opnametool met een MCP-koppeling, dan werkt de skill daar ook mee. Pas de toolnamen aan in `.claude/skills/gesprekken-ophalen/SKILL.md`.

## Met z'n allen

- Iedereen cloont dezelfde repo en heeft een eigen `.env`.
- Begin een sessie met `git pull`, eindig met een commit en `git push`. De melding bij het starten van een sessie helpt daarbij.
- Elke keer dat je de agent corrigeert, is een kandidaat voor een regel in `CLAUDE.md` onder "Voor de agent". Zo wordt hij elke week beter.

## Later: automatisch laten draaien

Een skill kan ook zonder dat iemand meekijkt draaien, bijvoorbeeld `/losse-eindjes` elke dag om 18:00 of `/kpi-stand` op maandagochtend, met `claude -p` vanuit cron, launchd of de taakplanner. Geef zo'n run dan alleen de tools die hij nodig heeft (`--allowedTools`), verbied schrijven (`--disallowedTools "Write" "Edit"`), en laat hem een voorstel in een kanaal posten in plaats van zelf taken aan te maken. Verwerken doe je daarna in een gewone sessie.

## Wat er nooit in hoort

Secrets, klantdata, transcripten en persoonlijke notes. Het staat ook in `CLAUDE.md`, maar het is belangrijk genoeg om twee keer te zeggen: wat eenmaal in git staat, krijg je er nooit meer helemaal uit.
