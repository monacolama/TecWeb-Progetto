# [Nome del sito] — Progetto di Tecnologie Web

Progetto di gruppo per il corso di Tecnologie Web (Università degli Studi di Padova, prof.ssa Ombretta Gaggi), A.A. 2026/2027.

**Gruppo:** [nome cognome] · [nome cognome] · [nome cognome] · [nome cognome]
**Referente:** [nome cognome, email]
**Sito pubblicato:** `https://tecweb.studenti.math.unipd.it/[nome.cognome]/`

Regole e convenzioni del progetto: [`docs/regole-progetto.md`](docs/regole-progetto.md) e [`docs/convenzioni/`](docs/convenzioni/).
Regolamento d'esame: [`docs/requisiti-esame.md`](docs/requisiti-esame.md).

---

## Lavorare in locale

Servono **PHP 8** e **MySQL o MariaDB**. Su macOS, ad esempio con Homebrew:

```bash
brew install php mariadb
brew services start mariadb
```

In alternativa va bene un pacchetto pronto come MAMP (macOS) o XAMPP (Windows/Linux).

1. Crea il database e importa lo schema:
   ```bash
   mysql -u root -e "CREATE DATABASE tecweb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
   mysql -u root tecweb < db/schema.sql
   ```
2. Copia `php/config.example.php` in `php/config.php` e inserisci le credenziali del tuo database locale. `php/config.php` non va mai in git.
3. Avvia il server dalla cartella del progetto e apri http://localhost:8000/
   ```bash
   php -S localhost:8000
   ```
4. Prima di ogni commit importante esegui i controlli:
   ```bash
   scripts/check.sh
   ```
   (la prima volta: `chmod +x scripts/*.sh`)

Utenti di prova: `admin` / `admin` (amministratore) e `user` / `user` (utente semplice).

## Flusso di lavoro con git

- `main` contiene sempre una versione funzionante.
- Per ogni funzionalità crea un branch: `git switch -c feature/nome-funzionalita`.
- Commit piccoli e con messaggi chiari, in italiano o inglese ma coerenti (es. `Aggiunge form di inserimento eventi`).
- Apri una pull request su GitHub e falla rivedere da almeno un altro componente prima del merge.
- Prima di iniziare a lavorare: `git switch main && git pull`.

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

## Consegna

Checklist completa: [`docs/checklist-consegna.md`](docs/checklist-consegna.md). In breve: sito su tecweb (account bloccato per la correzione) + zip su Moodle con sorgenti, dump del database e relazione, caricato dal referente entro la scadenza.
