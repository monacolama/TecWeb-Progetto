# Convenzioni PHP e Database

Fonte principale: slide "Il linguaggio PHP" (separazione struttura/comportamento, MySQLi, pulizia input, SQL injection, XSS, sessioni).

## Requisiti da coprire (dal regolamento)

- Pagine PHP che **raccolgono e pubblicano** dati inseriti dagli utenti.
- **Inserimento, modifica e cancellazione** di quei dati (CRUD completo).
- Almeno un **campo di testo libero** (`textarea`).
- **Validazione lato server** di tutti gli input.
- Dati salvati in un **database**, preferibilmente **in forma normale**.
- Utenti di prova `admin`/`admin` e `user`/`user` (se esistono le due classi di utenza).

## Separazione tra HTML e PHP

Le slide mostrano come **errato** mescolare HTML ed `echo` nello stesso file. Approccio da seguire:

- L'HTML sta in **template** (`templates/*.html`) che sono pagine/frammenti completi con **segnaposto** (es. `{{CONTENT}}`, `{{BREADCRUMB}}`, `{{ERRORS}}`).
- Il PHP legge il template con `file_get_contents`, calcola i contenuti e li sostituisce con `str_replace`, poi stampa il risultato.
- Header, menu e footer comuni in template separati, riusati da tutte le pagine (così la navigazione è sempre coerente).
- La pagina finale deve restare **XML ben formata**: controllare l'output reale con il validatore (non solo il template).

```php
<?php
require_once "php/page.php";

$template = file_get_contents("templates/events.html");
$content  = buildEventList($events);      // returns escaped HTML
$page     = str_replace(
    ["{{TITLE}}", "{{CONTENT}}"],
    ["Eventi", $content],
    $template
);
echo buildPage($page, "events");           // adds header/menu/footer, marks current link
```

- File con solo PHP: **omettere** il tag di chiusura `?>` (evita output indesiderato).
- `require_once` per i file indispensabili, con gestione dell'errore se mancano.
- Stile **coerente**: tutto a funzioni (come nel resto del progetto) oppure tutto a oggetti, senza mescolare i due approcci (consiglio da progetti passati, non richiesto dalla prof).
- Per gli errori usare **eccezioni** (`try/catch`): all'utente un messaggio comprensibile, mai dettagli tecnici, query o stack trace. In produzione `display_errors` disattivato.

## Connessione al database (server tecweb)

- Host: **`localhost`** (il DB sta sulla stessa macchina del web server; con il nome completo non funziona dall'esterno).
- Ogni utente ha già un database con **nome uguale alla propria login**.
- La password del DB è in un file di testo nella home dell'utente sul server, di nome `pwd_db_<anno>.txt`: il nome cambia ogni anno, quindi controllare con `ls ~`.
- Il file `.sql` da importare sul server inizia con `USE <login>;`.
- Errore frequentissimo: copiare i file sul server e **dimenticare di aggiornare `config.php`** con le credenziali del server.
- Versioni sul server (configurazione pubblicata su Moodle, novembre 2025): Debian 13, **PHP 8.4.27** e **MariaDB 11.8.6**. La pipeline su GitHub usa le stesse versioni.
- Le credenziali stanno in **un solo file** (`php/config.php`), incluso dagli altri. Tenere in git un `php/config.example.php` senza password reali, se il repository è pubblico.
- Usare **MySQLi** (come nelle slide) in stile a oggetti, e impostare il charset:

```php
<?php
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

function getConnection(): mysqli
{
    require "config.php"; // defines $dbHost, $dbUser, $dbPassword, $dbName
    $connection = new mysqli($dbHost, $dbUser, $dbPassword, $dbName);
    $connection->set_charset("utf8mb4");
    return $connection;
}
```

- Chiudere la connessione e liberare i risultati (`$result->free()`, `$connection->close()`).

## Sicurezza: "filter input, escape output"

Gli utenti vanno sempre considerati **potenzialmente malevoli**.

### Input
- Leggere i dati con `$_POST`/`$_GET` (o `filter_input`), controllando prima che esistano (`isset`).
- `trim` su tutti i campi testuali.
- **Validare** tipo, lunghezza, formato e valori ammessi con le **stesse regole** del JS:
  - numeri: `filter_var($v, FILTER_VALIDATE_INT, ...)` o `ctype_digit`;
  - email: `filter_var($v, FILTER_VALIDATE_EMAIL)`;
  - testo: `mb_strlen($v) <= MAX`, eventuale `preg_match`;
  - date: `DateTime::createFromFormat` + controllo;
  - valori da elenco (select/radio): `in_array($v, $allowed, true)`.
- **Non** salvare nel DB testo già trasformato con `htmlentities`: si salva il dato pulito, l'escape si fa in output.

### Query: sempre prepared statements
La concatenazione di input nelle query espone a **SQL injection**. Mai fare `"... WHERE id = $id"`.

> Nelle slide le query di esempio sono costruite concatenando stringhe dopo aver "pulito" l'input. Noi usiamo i prepared statements perché separano il codice SQL dai dati: è l'applicazione più sicura del principio "filter input, escape output" visto a lezione. Da saper spiegare all'orale.

```php
$stmt = $connection->prepare("UPDATE event SET title = ?, description = ? WHERE id = ? AND user_id = ?");
$stmt->bind_param("ssii", $title, $description, $eventId, $userId);
$stmt->execute();
$stmt->close();
```

### Output
- **Tutto** ciò che proviene dal DB o dall'utente e finisce in pagina passa da:

```php
function e(string $value): string
{
    return htmlspecialchars($value, ENT_QUOTES | ENT_XML1, "UTF-8");
}
```

  (protegge dagli attacchi **XSS** e mantiene l'output XML ben formato).
- Testo libero con a capo: `nl2br(e($text))` produce `<br />`, compatibile XML.

### Autenticazione e sessioni
- Password salvate **solo** come hash: `password_hash($password, PASSWORD_DEFAULT)` e verifica con `password_verify`. Anche `admin` e `user` hanno l'hash nel dump.
- `session_start()` in cima alle pagine che usano la sessione; dopo il login `session_regenerate_id(true)`.
- Ogni pagina riservata controlla **sul server** che l'utente sia loggato e abbia il ruolo giusto; un utente può modificare/cancellare **solo i propri** dati (controllo `user_id` nella query), l'admin quelli previsti.
- Logout: svuotare `$_SESSION` e `session_destroy()`.
- Le operazioni che modificano dati avvengono **solo via `POST`**, mai tramite link `GET`.
- Consigliato: token CSRF nei form di modifica/cancellazione (scelta nostra, non richiesta).
- Dopo un `POST` riuscito, **redirect** (pattern Post/Redirect/Get) con messaggio di conferma, così il refresh non reinvia i dati. Redirect con percorso **relativo**: `header("Location: events.php?saved=1");`.

### Upload di file (se previsto)
- Controllare dimensione, estensione e tipo MIME reale (`finfo`), rinominare il file, salvarlo in una cartella senza esecuzione di script.

## Feedback all'utente

- In caso di errori di validazione **niente redirect**: la stessa richiesta ripresenta il form **con tutti i dati già inseriti**, numeri compresi (in revisione 2025-26 la prof ha segnalato un campo età che tornava a 0). Il redirect Post/Redirect/Get si fa **solo dopo** un salvataggio riuscito.
- Il form ripresentato contiene anche la lista degli errori (es. `<ul>` con un `<li>` per errore, come nell'esempio della classe `Materiale` nelle slide), ogni errore collegato al suo campo.
- Dopo inserimento/modifica/cancellazione: messaggio di conferma chiaro ("Evento salvato correttamente.").
- Pagine di errore personalizzate per **404** e **500**, coerenti con il resto del sito (scelta nostra, consigliata).
- **`.htaccess`**: sul server tecweb le direttive `Options` (es. `Options -Indexes`) causano **errore 500**; `ErrorDocument` richiede un percorso assoluto (`/login/404.php`), in conflitto con i link relativi. Se lo usiamo, va provato sul server e indicato in relazione come operazione di installazione; altrimenti le pagine di errore si gestiscono dal PHP (es. 404 per un `id` inesistente).

## Database

- Motore **InnoDB**, charset **utf8mb4**.
- Schema **normalizzato almeno in 3NF**: niente attributi ripetuti, niente dati derivabili salvati due volte, tabelle separate per entità distinte, relazioni N:M con tabella ponte.
- Chiavi primarie su ogni tabella, **chiavi esterne** con vincoli (`ON DELETE CASCADE`/`RESTRICT` ragionati), `NOT NULL` e `UNIQUE` dove serve, lunghezze dei campi coerenti con la validazione.
- Nomi di tabelle e colonne in inglese, `snake_case`, tabelle al singolare (es. `user`, `event`, `event_category`).
- Lo schema (`db/schema.sql`) e un dump con dati di esempio (`db/dump.sql`) stanno nel repository; il **dump va consegnato** nello zip su Moodle.
- Il dump deve contenere gli utenti `admin` e `user` (password hashate) e abbastanza contenuti per mostrare tutte le funzionalità.
- Documentare in relazione lo schema (diagramma E-R o logico) e spiegare la normalizzazione.

## Permessi sul server

- File: **644** (`rw-r--r--`), cartelle: **755** (`rwxr-xr-x`). Verificare sul server tecweb che le pagine PHP vengano eseguite e non scaricate.
- Nessun file sensibile accessibile dal web oltre a quanto necessario (es. niente dump o file di configurazione leggibili come testo).
