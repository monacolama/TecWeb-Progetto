# [Nome del sito] — Progetto di Tecnologie Web

Progetto di gruppo per il corso di Tecnologie Web (Università degli Studi di Padova, prof.ssa Ombretta Gaggi), A.A. 2026/2027.

**Gruppo:** [nome cognome] · [nome cognome] · [nome cognome] · [nome cognome]
**Referente:** [nome cognome, email]
**Sito pubblicato:** `https://tecweb.studenti.math.unipd.it/[nome.cognome]/`

Regole e convenzioni del progetto: [`docs/regole-progetto.md`](docs/regole-progetto.md) e [`docs/convenzioni/`](docs/convenzioni/).
Chi fa cosa e decisioni da prendere insieme: [`docs/divisione-lavoro.md`](docs/divisione-lavoro.md).
Come si scrive la relazione: [`docs/relazione.md`](docs/relazione.md).
Regolamento d'esame: [`docs/requisiti-esame.md`](docs/requisiti-esame.md).
Errori segnalati dalla prof negli anni passati, da leggere prima di iniziare: [`docs/errori-noti.md`](docs/errori-noti.md).

## Indice

1. [Struttura del progetto](#struttura-del-progetto)
2. [Ambiente di sviluppo (VS Code)](#ambiente-di-sviluppo-vs-code)
3. [Lavorare in locale](#lavorare-in-locale)
4. [Script di supporto](#script-di-supporto)
5. [Controlli automatici su GitHub](#controlli-automatici-su-github)
6. [Aggiungere una nuova pagina](#aggiungere-una-nuova-pagina)
7. [Flusso di lavoro con git](#flusso-di-lavoro-con-git)
8. [Prima di ogni commit e pull request](#prima-di-ogni-commit-e-pull-request)
9. [Configurazione della repository (una sola volta)](#configurazione-della-repository-una-sola-volta)
10. [Pubblicazione su tecweb](#pubblicazione-su-tecweb)
11. [Consegna](#consegna)

---

## Struttura del progetto

```
/
├── index.php            # pagine pubbliche (*.php) nella radice
├── templates/           # HTML con segnaposto {{NOME}}: layout.html (comune) + un frammento per pagina
├── php/                 # logica: config.php (NON in git), db.php, page.php, utils.php
├── css/                 # style.css (schermo, mobile first) e print.css (stampa)
├── js/                  # script.js, unico file JavaScript, caricato con defer
├── images/              # immagini ottimizzate
├── db/                  # schema.sql (tabelle + utenti admin/user), dump.sql a fine progetto
├── scripts/             # check.sh (controlli) e deploy.sh (pubblicazione)
├── .github/             # controlli automatici su GitHub: workflows/checks.yml, pa11yci.json
└── docs/                # regole, convenzioni, regolamento, relazione, checklist (non vanno sul server)
```

---

## Ambiente di sviluppo (VS Code)

### Aprire il progetto

File → Apri cartella… → la cartella della repo. Oppure da terminale, nella cartella del progetto:

```bash
code .
```

Se il comando `code` non esiste: `Cmd+Shift+P` (`Ctrl+Shift+P` su Windows/Linux) → "Shell Command: Install 'code' command in PATH".

### Estensioni consigliate

Pannello Estensioni: `Cmd+Shift+X`. Cercale per nome:

| Estensione | A cosa serve |
|---|---|
| **EditorConfig for VS Code** | Applica `.editorconfig`: UTF-8, fine riga LF, indentazione a 4 spazi, uguale per tutti |
| **PHP Intelephense** | Completamento, navigazione e segnalazione errori nel PHP |
| **axe Accessibility Linter** (Deque) | Segnala problemi di accessibilità nell'HTML mentre scrivi (alt mancanti, label assenti, ...) |
| **HTMLHint** | Controlla l'HTML (tag non chiusi, attributi duplicati, id ripetuti) |
| **Code Spell Checker** + **Italian - Code Spell Checker** | Refusi nei testi del sito e nei commenti |
| **GitLens** (facoltativa) | Mostra chi ha modificato ogni riga e la cronologia dei file |

**Da evitare:**
- **Live Server** e simili: non eseguono il PHP. Usare il server di PHP (vedi sotto).
- Formattatori automatici al salvataggio (Prettier, Beautify, ...) se non li decide tutto il gruppo: riformattano il codice degli altri e possono alterare la sintassi XML (es. `<br />`).
- Impostazioni "Area di lavoro" (cartella `.vscode/`): ognuno usa le proprie impostazioni utente; `.vscode/` è comunque esclusa dal `.gitignore`.

### Scorciatoie utili

| Azione | macOS | Windows/Linux |
|---|---|---|
| Terminale integrato | ``Ctrl+` `` | ``Ctrl+` `` |
| Cerca un file | `Cmd+P` | `Ctrl+P` |
| Cerca in tutto il progetto | `Cmd+Shift+F` | `Ctrl+Shift+F` |
| Palette dei comandi | `Cmd+Shift+P` | `Ctrl+Shift+P` |
| Pannello git | `Ctrl+Shift+G` | `Ctrl+Shift+G` |
| Anteprima Markdown (per i file in `docs/`) | `Cmd+Shift+V` | `Ctrl+Shift+V` |

---

## Lavorare in locale

Servono **PHP 8** e **MySQL o MariaDB**. Su macOS, con Homebrew:

```bash
brew install php mariadb
brew services start mariadb
```

In alternativa va bene un pacchetto pronto come MAMP (macOS) o XAMPP (Windows/Linux). Verifica con `php -v`.

1. Crea il database e importa lo schema:
   ```bash
   mysql -u root -e "CREATE DATABASE tecweb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
   mysql -u root tecweb < db/schema.sql
   ```
2. Copia `php/config.example.php` in `php/config.php` e inserisci le credenziali del tuo database locale. **`php/config.php` non va mai in git** (è già nel `.gitignore`).
3. Avvia il server dalla cartella del progetto e apri http://localhost:8000/
   ```bash
   php -S localhost:8000
   ```
   Lascia questo terminale aperto e aprine un secondo (pulsante `+` nel pannello terminale) per gli altri comandi. Per fermare il server: `Ctrl+C`.

Utenti di prova: `admin` / `admin` (amministratore) e `user` / `user` (utente semplice).

---

## Script di supporto

Si lanciano dalla cartella del progetto. Se compare "Permission denied": `chmod +x scripts/*.sh` (oppure `bash scripts/check.sh`).

### `scripts/check.sh` — controlli automatici

```bash
scripts/check.sh
```

Esegue tre gruppi di controlli e termina con `All checks passed` se è tutto in ordine, altrimenti mostra il file e la riga del problema:

1. **Sintassi PHP** — `php -l` su ogni file `.php`: trova errori come `;` mancanti o parentesi non chiuse.
2. **File sorgente** — cerca nei file `.php`, `.html`, `.css`, `.js`:
   - link assoluti (`href="/...`, `src="/...`, `action="/...`, `url(/...)`, `Location: /...`, `http://localhost`), vietati dal regolamento;
   - stili inline (`style="..."`, `<style>`), script inline (`<script>` senza `src`, con o senza altri attributi) e attributi evento (`onclick="..."` ecc.), che violano la separazione tra contenuto, presentazione e comportamento;
   - risorse esterne: `<script>`/`<link>` verso `http(s)://` (CDN) e `url(http...)`/`@import` remoti nei CSS;
   - gli errori segnalati dalla prof negli anni passati ([`docs/errori-noti.md`](docs/errori-noti.md)): `!important` in `print.css`, `element.style` o `setAttribute("style", ...)` nel JS, `tabindex` positivi, `.htaccess` con `Options`;
   - le regole di [`docs/convenzioni/css.md`](docs/convenzioni/css.md): niente `outline: none`/`outline: 0`, niente `font-size` in `px` in `style.css`.
3. **Output delle pagine** — avvia per un istante il server PHP (con gli errori PHP visibili), scarica ogni pagina `.php` della radice e controlla che:
   - risponda con codice **HTTP 200** e non mostri **warning, notice, deprecation o errori PHP**;
   - non contenga segnaposto `{{...}}` non sostituiti;
   - sia **XML ben formato** (`xmllint`): trova tag non chiusi, `<br>` senza `/`, attributi senza virgolette, entità come `&nbsp;` (che in XML non esistono: usare `&#160;`);
   - abbia **un solo `h1`**, un `<title>` non vuoto di al massimo 60 caratteri e una `meta description` non vuota di al massimo 145;
   - `<title>` e `meta description` siano **diversi in ogni pagina**.

**Cosa NON controlla** (va fatto a mano, vedi [`docs/convenzioni/accessibilita.md`](docs/convenzioni/accessibilita.md)):
- la validità HTML5 e CSS → [W3C Nu Validator](https://validator.w3.org/nu/) e [W3C CSS Validator](https://jigsaw.w3.org/css-validator/);
- l'accessibilità → WAVE, axe DevTools, Lighthouse, navigazione da tastiera, screen reader;
- le pagine che richiedono login, dati nel database o un invio di form (lo script vede solo il primo caricamento).

Requisiti: `php` (con l'estensione `mbstring`, presente nelle installazioni normali), `curl` e `xmllint` (su macOS `curl` e `xmllint` sono già installati).

### `scripts/check-users.php` — utenti per la correzione

```bash
php scripts/check-users.php
```

Controlla nel database configurato in `php/config.php` che esistano gli utenti richiesti dal regolamento, `admin`/`admin` (ruolo `admin`) e `user`/`user` (ruolo `user`), e che la password funzioni davvero con `password_verify`. Lo esegue la pipeline dopo aver importato `db/schema.sql`; in locale serve il database avviato e importato.

### `scripts/deploy.sh` — pubblicazione su tecweb

```bash
scripts/deploy.sh
```

- Copia sul server, in `~/public_html/`, **solo i file tracciati da git**, escludendo `docs/`, `scripts/`, `db/`, `.github/`, `README.md` e i file di configurazione dell'editor. File locali non in git non arrivano mai sul server.
- **Non** copia `php/config.php`: sul server va creato una volta a mano (vedi [Pubblicazione](#pubblicazione-su-tecweb)).
- Alla fine imposta i permessi: cartelle `755`, file `644`.
- Va eseguito solo dal componente sul cui account è ospitato il sito e richiede l'alias `tecweb` in `~/.ssh/config`.
- Pubblica i file così come sono **nella tua cartella**: prima fai `git switch main && git pull`.

---

## Controlli automatici su GitHub

A ogni **push** (su qualsiasi branch) e a ogni **pull request** verso `main`, GitHub Actions esegue la pipeline **"Controlli automatici"** definita in [`.github/workflows/checks.yml`](.github/workflows/checks.yml). Dura 2–4 minuti e non richiede nulla sul proprio computer.

### Cosa controlla

La pipeline prepara un server con le stesse versioni di tecweb (PHP 8.4 e MariaDB 11.8.6, dalla configurazione pubblicata su Moodle) e un database di prova (in cui importa `db/schema.sql`), avvia il sito e poi esegue, in ordine:

| # | Controllo | Strumento | Cosa trova |
|---|---|---|---|
| 1 | Utenti `admin`/`admin` e `user`/`user` | `scripts/check-users.php` | utenti mancanti, password o ruolo sbagliati in `db/schema.sql` |
| 2 | Sintassi PHP, file sorgente, errori noti, output delle pagine | `scripts/check.sh` | gli stessi errori dello script locale (vedi sopra) |
| 3 | Validità **HTML5** di ogni pagina `.php` della radice | Nu Html Checker (`vnu.jar`), lo stesso motore di [validator.w3.org/nu](https://validator.w3.org/nu/) | tag o attributi non validi, elementi annidati male, `id` duplicati, attributi obbligatori mancanti |
| 4 | Validità **CSS** di `css/*.css` | Nu Html Checker in modalità CSS | proprietà o valori inesistenti, errori di sintassi |
| 5 | **Accessibilità** WCAG 2.x livello AA | [pa11y-ci](https://github.com/pa11y/pa11y-ci) con due motori, axe e HTML_CodeSniffer | contrasti insufficienti, immagini senza `alt`, campi senza `label`, titoli fuori gerarchia, ARIA usato male, lingua mancante |
| 6 | **Link interni rotti** | [linkinator](https://github.com/JustinBeckwith/linkinator), partendo da `index.php` e seguendo tutti i link | pagine, immagini, CSS o JS che rispondono 404 o 500 |

Note:
- Il passo 3 ignora solo l'avviso informativo sulla barra finale degli elementi vuoti (`<br />`): la usiamo apposta per rispettare la sintassi XML richiesta dal regolamento.
- I link esterni non vengono controllati (dipenderebbero da siti di terzi).
- Le pagine vengono controllate **come le vede un visitatore non autenticato**: le aree riservate e i form inviati vanno ancora provati a mano.
- I controlli automatici trovano circa metà dei problemi di accessibilità: i test manuali (tastiera, screen reader, zoom) restano obbligatori, vedi [`docs/convenzioni/accessibilita.md`](docs/convenzioni/accessibilita.md).

### Come leggere i risultati

- Accanto a ogni commit (pagina principale della repo, elenco dei commit) e in fondo a ogni pull request compare un'icona: 🟡 in corso, ✅ tutto superato, ❌ almeno un controllo fallito.
- Cliccando sull'icona → "Details" (oppure dalla scheda **Actions** della repo) si apre l'esecuzione: ogni passo numerato si espande e mostra il file, la riga e il messaggio dell'errore.
- Se fallisce, correggi in locale, fai un nuovo commit e un nuovo push sullo stesso branch: la pipeline riparte da sola e la pull request si aggiorna.
- Per rilanciarla senza modifiche: scheda **Actions** → "Controlli automatici" → "Run workflow".

### Riprodurre i controlli in locale (facoltativo)

I passi 1 e 2 si riproducono con `php scripts/check-users.php` e `scripts/check.sh`. Per gli altri servono Node.js e Java; con il server avviato (`php -S localhost:8000`), in un secondo terminale:

```bash
npx pa11y-ci --config .github/pa11yci.json http://localhost:8000/index.php
npx linkinator http://localhost:8000/index.php --recurse --skip "^(?!http://localhost)"
```

In alternativa, per HTML e CSS basta incollare il sorgente della pagina in [validator.w3.org/nu](https://validator.w3.org/nu/) e il CSS in [jigsaw.w3.org/css-validator](https://jigsaw.w3.org/css-validator/). La cartella `node_modules/` eventualmente creata è esclusa da git.

---

## Aggiungere una nuova pagina

1. Crea `templates/nome-pagina.html` con **solo il contenuto di `<main>`** (a partire da un `<h1>`).
2. Crea `nome-pagina.php` nella radice, copiando `index.php` e cambiando titolo, descrizione, parole chiave, breadcrumb, template e `currentPage`.
3. Aggiungi la voce del menu in `MENU_ITEMS` dentro `php/page.php` (la chiave deve coincidere con `currentPage`).
4. Esegui `scripts/check.sh` e controlla la pagina nel browser e con il validatore.

Header, menu, breadcrumb e footer sono in `templates/layout.html` e valgono per tutte le pagine: modificali solo lì.

---

## Flusso di lavoro con git

Regole:
- `main` contiene sempre una versione funzionante: **non** si lavora direttamente su `main` (GitHub lo impedisce, vedi [Configurazione della repository](#configurazione-della-repository-una-sola-volta)).
- Un branch per ogni funzionalità: `feature/nome-funzionalita` (es. `feature/form-eventi`), `fix/descrizione` per le correzioni.
- Commit piccoli, messaggi chiari in italiano all'indicativo (es. `Aggiunge form di inserimento eventi`).
- Ogni modifica entra in `main` con una **pull request** che ha **tutti i controlli automatici verdi** ed è approvata da almeno un altro componente.

### Da terminale

```bash
git switch main && git pull                 # parti sempre da main aggiornato
git switch -c feature/nome-funzionalita     # nuovo branch
# ... lavori ...
git add -p                                  # scegli cosa includere (oppure git add <file>)
git commit -m "Aggiunge ..."
git push -u origin feature/nome-funzionalita
```

Poi su GitHub: "Compare & pull request" → assegna un revisore → attendi i controlli ✅ e l'approvazione → "Squash and merge" (o "Merge") → elimina il branch.

### Da VS Code

1. In basso a sinistra c'è il nome del branch: assicurati di essere su `main` e premi l'icona di sincronizzazione (pull).
2. Clicca sul nome del branch → "Crea nuovo ramo…".
3. Nel pannello git (`Ctrl+Shift+G`) clicca su un file per vedere le differenze, premi `+` per includerlo, scrivi il messaggio e premi "Commit".
4. "Pubblica ramo" per caricarlo su GitHub, poi apri la pull request dal sito.

### Conflitti

Se `git pull` o il merge segnalano un conflitto, VS Code evidenzia le parti in conflitto con i pulsanti "Accetta modifica corrente / in arrivo / entrambe". Risolvi, salva, poi `git add` e `git commit`. Nel dubbio, chiedi a chi ha scritto l'altra parte.

---

## Prima di ogni commit e pull request

- [ ] `scripts/check.sh` senza errori (prima del commit)
- [ ] Pipeline "Controlli automatici" ✅ sulla pull request (dopo il push)
- [ ] Pagina controllata nel browser, anche a larghezza 320px e con zoom al 200%
- [ ] Pagine modificate valide al [W3C Nu Validator](https://validator.w3.org/nu/) (incolla l'HTML generato: tasto destro → "Visualizza sorgente pagina")
- [ ] Navigazione da tastiera funzionante (Tab, Shift+Tab, Invio)
- [ ] Nessun `var_dump`, `console.log`, file di prova o credenziali nel commit
- [ ] Testi in lingua straniera marcati con `lang`, abbreviazioni con `abbr`

Checklist completa per ogni modifica: sezione 4 di [`docs/regole-progetto.md`](docs/regole-progetto.md).

---

## Configurazione della repository (una sola volta)

Da fare dalla proprietaria della repo su GitHub.

### 1. Collaboratori
Settings → Collaborators → "Add people": invitare gli altri tre componenti (devono accettare l'invito via email).

### 2. Email nei commit
La repo è **pubblica**: nome ed email usati nei commit sono visibili a chiunque. Per non esporre l'email personale, ognuno può:
1. su GitHub: Settings (del proprio profilo) → Emails → attivare "Keep my email addresses private" e copiare l'indirizzo `...@users.noreply.github.com`;
2. sul proprio computer: `git config --global user.email "ID+utente@users.noreply.github.com"`.

### 3. Protezione del branch `main`
Settings → Rules → Rulesets → "New ruleset" → "New branch ruleset":
- **Ruleset name:** `main`; **Enforcement status:** Active
- **Target branches:** "Add target" → "Include default branch"
- Spuntare:
  - **Restrict deletions**
  - **Block force pushes**
  - **Require a pull request before merging** → "Required approvals": `1`
  - **Require status checks to pass** → "Add checks" → cercare e aggiungere **`Controlli automatici`**
- "Create".

Il controllo `Controlli automatici` compare nell'elenco solo dopo che la pipeline è stata eseguita almeno una volta. Da quel momento nessuno (proprietaria compresa) può fare push diretti su `main` o unire una pull request con controlli falliti o senza approvazione.

---

## Pubblicazione su tecweb

Istruzioni ufficiali: https://www.studenti.math.unipd.it/tecweb/

1. Scarica username (`m0000000`) e chiave `.pem` da https://authenticate.math.unipd.it/ssh/ e mettila in `~/.ssh/` con `chmod 600`.
2. Configura `~/.ssh/config` con i due blocchi `sshrc` (server ponte) e `tecweb` (con `ProxyJump sshrc`) come indicato nella guida, poi prova con `ssh tecweb`.
3. Sul server, una sola volta:
   - leggi la password del database: `ls ~/*.txt` e `cat` del file trovato;
   - crea `~/public_html/php/config.php` con host `localhost`, utente `nome.cognome`, la password e il nome del database;
   - importa `db/schema.sql` (o il dump) da phpMyAdmin: `https://tecweb.studenti.math.unipd.it/phpmyadmin/` da eduroam, oppure `http://localhost:8080/phpmyadmin/` con il tunnel aperto.
4. Dal tuo computer, nella cartella del progetto: `scripts/deploy.sh`.
5. Apri il sito: da eduroam `https://tecweb.studenti.math.unipd.it/nome.cognome/`; da casa apri prima il tunnel
   `ssh -N -L 8080:tecweb.studenti.math.unipd.it:80 sshrc` e poi vai su `http://localhost:8080/nome.cognome/`.

Se il sito risponde **403 Forbidden**: `ssh tecweb 'chmod -R a+rX ~/public_html'`.
La guida indica `index.html` come pagina iniziale: verificare che il server apra anche `index.php`.

---

## Consegna

Checklist completa: [`docs/checklist-consegna.md`](docs/checklist-consegna.md). In breve: sito su tecweb (account bloccato per la correzione) + zip su Moodle con sorgenti, dump del database e relazione, caricato dal referente entro la scadenza.
