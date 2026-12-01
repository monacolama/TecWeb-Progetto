# [Nome del sito] — Progetto di Tecnologie Web

Progetto di gruppo per il corso di Tecnologie Web (Università degli Studi di Padova, prof.ssa Ombretta Gaggi), A.A. 2026/2027.

**Gruppo:** [nome cognome] · [nome cognome] · [nome cognome] · [nome cognome]
**Referente:** [nome cognome, email]
**Sito pubblicato:** `https://tecweb.studenti.math.unipd.it/[nome.cognome]/`

Regole e convenzioni del progetto: [`docs/regole-progetto.md`](docs/regole-progetto.md) e [`docs/convenzioni/`](docs/convenzioni/).
Regolamento d'esame: [`docs/requisiti-esame.md`](docs/requisiti-esame.md).

## Indice

1. [Struttura del progetto](#struttura-del-progetto)
2. [Ambiente di sviluppo (VS Code)](#ambiente-di-sviluppo-vs-code)
3. [Lavorare in locale](#lavorare-in-locale)
4. [Script di supporto](#script-di-supporto)
5. [Aggiungere una nuova pagina](#aggiungere-una-nuova-pagina)
6. [Flusso di lavoro con git](#flusso-di-lavoro-con-git)
7. [Prima di ogni commit e pull request](#prima-di-ogni-commit-e-pull-request)
8. [Pubblicazione su tecweb](#pubblicazione-su-tecweb)
9. [Consegna](#consegna)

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
2. **Link relativi e separazione dei livelli** — cerca nei file `.php`, `.html`, `.css`, `.js`:
   - link assoluti (`href="/...`, `src="/...`, `action="/...`, `url(/...)`, `Location: /...`, `http://localhost`), vietati dal regolamento;
   - stili inline (`style="..."`, `<style>`), script inline (`<script>` senza `src`) e attributi evento (`onclick="..."` ecc.), che violano la separazione tra contenuto, presentazione e comportamento.
3. **XML ben formato** — avvia per un istante il server PHP, scarica l'output di ogni pagina `.php` nella radice e lo controlla con `xmllint`. Trova tag non chiusi, `<br>` senza `/`, attributi senza virgolette, entità come `&nbsp;` (che in XML non esistono: usare `&#160;`).

**Cosa NON controlla** (va fatto a mano, vedi [`docs/convenzioni/accessibilita.md`](docs/convenzioni/accessibilita.md)):
- la validità HTML5 e CSS → [W3C Nu Validator](https://validator.w3.org/nu/) e [W3C CSS Validator](https://jigsaw.w3.org/css-validator/);
- l'accessibilità → WAVE, axe DevTools, Lighthouse, navigazione da tastiera, screen reader;
- le pagine che richiedono login, dati nel database o un invio di form (lo script vede solo il primo caricamento).

Requisiti: `php`, `curl` e `xmllint` (su macOS `curl` e `xmllint` sono già installati).

### `scripts/deploy.sh` — pubblicazione su tecweb

```bash
scripts/deploy.sh
```

- Copia sul server, in `~/public_html/`, **solo i file tracciati da git**, escludendo `docs/`, `scripts/`, `db/`, `README.md` e i file di configurazione dell'editor. File locali non in git non arrivano mai sul server.
- **Non** copia `php/config.php`: sul server va creato una volta a mano (vedi [Pubblicazione](#pubblicazione-su-tecweb)).
- Alla fine imposta i permessi: cartelle `755`, file `644`.
- Va eseguito solo dal componente sul cui account è ospitato il sito e richiede l'alias `tecweb` in `~/.ssh/config`.
- Pubblica i file così come sono **nella tua cartella**: prima fai `git switch main && git pull`.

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
- `main` contiene sempre una versione funzionante: **non** si lavora direttamente su `main`.
- Un branch per ogni funzionalità: `feature/nome-funzionalita` (es. `feature/form-eventi`), `fix/descrizione` per le correzioni.
- Commit piccoli, messaggi chiari in italiano all'indicativo (es. `Aggiunge form di inserimento eventi`).
- Ogni modifica entra in `main` con una **pull request** rivista da almeno un altro componente.

### Da terminale

```bash
git switch main && git pull                 # parti sempre da main aggiornato
git switch -c feature/nome-funzionalita     # nuovo branch
# ... lavori ...
git add -p                                  # scegli cosa includere (oppure git add <file>)
git commit -m "Aggiunge ..."
git push -u origin feature/nome-funzionalita
```

Poi su GitHub: "Compare & pull request" → assegna un revisore → merge dopo l'approvazione → elimina il branch.

### Da VS Code

1. In basso a sinistra c'è il nome del branch: assicurati di essere su `main` e premi l'icona di sincronizzazione (pull).
2. Clicca sul nome del branch → "Crea nuovo ramo…".
3. Nel pannello git (`Ctrl+Shift+G`) clicca su un file per vedere le differenze, premi `+` per includerlo, scrivi il messaggio e premi "Commit".
4. "Pubblica ramo" per caricarlo su GitHub, poi apri la pull request dal sito.

### Conflitti

Se `git pull` o il merge segnalano un conflitto, VS Code evidenzia le parti in conflitto con i pulsanti "Accetta modifica corrente / in arrivo / entrambe". Risolvi, salva, poi `git add` e `git commit`. Nel dubbio, chiedi a chi ha scritto l'altra parte.

---

## Prima di ogni commit e pull request

- [ ] `scripts/check.sh` senza errori
- [ ] Pagina controllata nel browser, anche a larghezza 320px e con zoom al 200%
- [ ] Pagine modificate valide al [W3C Nu Validator](https://validator.w3.org/nu/) (incolla l'HTML generato: tasto destro → "Visualizza sorgente pagina")
- [ ] Navigazione da tastiera funzionante (Tab, Shift+Tab, Invio)
- [ ] Nessun `var_dump`, `console.log`, file di prova o credenziali nel commit
- [ ] Testi in lingua straniera marcati con `lang`, abbreviazioni con `abbr`

Checklist completa per ogni modifica: sezione 4 di [`docs/regole-progetto.md`](docs/regole-progetto.md).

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
