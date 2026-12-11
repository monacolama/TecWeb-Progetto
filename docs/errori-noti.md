# Errori noti e lezioni dagli anni precedenti

Raccolta di ciò che la prof ha segnalato ai gruppi negli anni passati e di ciò che emerge dai progetti valutati 30 o 30 e lode.
Da leggere **prima di iniziare** e **prima di ogni consegna**.

> Le sezioni A–C vengono dalla docente (revisioni, note, lezioni). Le sezioni D–E sono **consigli tratti da progetti passati, non richiesti dalla prof**: utili, ma nel dubbio vale il regolamento (`docs/requisiti-esame.md`) e, se serve, si chiede direttamente alla prof.

---

## A. Errori segnalati dalla prof in revisione (a.a. 2025-26)

Sono errori trovati in un progetto consegnato. La prof ha detto che il punto sul JS è un "errore fatto da tutti".

| # | Errore segnalato | Cosa facciamo noi | Dettagli |
|---|---|---|---|
| 1 | Il foglio di stampa non deve usare `!important` | `print.css` **riparte da zero**: `style.css` ha `media="screen"`, quindi in stampa vale solo `print.css` e non c'è nulla da sovrascrivere | `convenzioni/css.md` → Stampa |
| 2 | Immagini troppo grandi in stampa: occupano spazio e consumano inchiostro | In `print.css` le immagini di contenuto sono ridotte (es. `max-width: 40%`), quelle decorative non si stampano | `convenzioni/css.md` → Stampa |
| 3 | Mancava il colore per i link visitati nella barra di navigazione e per gli stati dei pulsanti | `:visited` distinto **ovunque**, menu compreso; pulsanti con stati `:hover`, `:focus`, `:active` | `convenzioni/css.md` → Link, focus e stati |
| 4 | JavaScript non deve modificare lo stile con `element.style` | Solo `classList.add/remove/toggle`; l'aspetto delle classi è definito nel CSS | `convenzioni/javascript.md` |
| 5 | Un form con dati non validi veniva inviato al secondo tentativo (il PHP poi bloccava l'inserimento) | Il JS blocca l'invio **già al primo tentativo** (`preventDefault`); va testato esplicitamente | `convenzioni/javascript.md` → Validazione |
| 6 | Con il form errato un campo numerico (età) tornava a 0 | In caso di errore il PHP ripresenta il form con **tutti** i valori inseriti, numeri compresi | `convenzioni/php-database.md` → Feedback |

## B. JavaScript disattivato (nota della docente, 2022)

- Il corretto funzionamento del sito **con JavaScript disattivato non è più richiesto**.
- Resta però un problema se è il JS a **creare o iniettare i contenuti** del sito (SEO e accessibilità): i contenuti devono essere nell'HTML prodotto dal server.
- Il JS va comunque **provato su browser diversi**, evitando sintassi troppo recenti.
- In relazione **non** scrivere "il sito è accessibile perché funziona con JS disattivato".

**Scelta del gruppo:** contenuti e operazioni CRUD passano da HTML + PHP e quindi funzionano anche senza JS (form inviati al server, conferma delle cancellazioni in una pagina PHP). Per menu e miglioramenti di interfaccia il funzionamento senza JS è **facoltativo**.

## C. Cosa la prof ricorda sempre

- **Total Validator**: lo raccomanda a ogni occasione. Usare la versione **Basic** (presente nei laboratori), non la "Test". Per le pagine dietro login (area utente, area admin) installare l'estensione del browser e, nelle opzioni, scegliere **"Send DOM"** invece di "Send URL", tenendo aperta l'applicazione. Gli errori di ortografia segnalati si possono ignorare: il dizionario italiano è limitato.
- **Sito di riferimento** indicato come "da 30": https://www.bonaegava.com/ — accessibile e ben fatto. La grafica conta il giusto: deve essere curata, non spettacolare.
- Il materiale degli studenti (guide, appunti) va preso "cum grano salis": nel dubbio si chiede alla prof.

## D. Cosa hanno in comune i progetti valutati 30 (consigli, non requisiti)

- **Template HTML statici e validabili** con segnaposto, riempiti dal PHP (lo stesso approccio di `templates/` + `buildPage()`).
- **Aiuti alla navigazione**: link "Salta al contenuto" come primo elemento, "Torna su" nelle pagine lunghe, breadcrumb in ogni pagina.
- **Voce corrente del menu non linkata** (niente link circolari), giustificato in relazione.
- **Validazione JS accessibile**: `preventDefault`, messaggio vicino al campo collegato con `aria-describedby`, `aria-invalid`, focus sul primo campo errato.
- **Relazione onesta**: ogni falso positivo dei validatori spiegato uno per uno; i limiti noti dichiarati (es. "non siamo riusciti a ottenere 3:1 tra link visitato e non visitato, li distinguiamo con la sottolineatura").
- **Contrasti documentati** in tabella: testo, link, link visitato, sfondo.
- **`robots.txt`** con `Disallow` per le pagine private e di servizio; la sitemap è facoltativa (si può motivare l'assenza con una gerarchia piatta).
- **Ruoli** in relazione elencati per persona (chi ha fatto HTML, CSS, JS, PHP, DB, test, relazione).

## E. Rischi visti nei progetti passati (da evitare)

- `onclick` e altri `on*` nell'HTML; `element.style` nel JS.
- `tabindex` positivi usati per "aggiustare" l'ordine di tabulazione: l'ordine giusto si ottiene con l'ordine del DOM.
- Focus **trattenuto** sul campo errato finché non viene corretto: diventa una trappola da tastiera.
- Tag vuoti non chiusi (es. `<link ...>` senza `/>`): violano la sintassi XML richiesta.
- Credenziali del database nel repository (vedi `php/config.php`, escluso da git).
- `.htaccess` con `Options ...`: sul server del corso causa **errore 500**. `ErrorDocument` richiede percorsi assoluti, in conflitto con i link relativi (vedi `convenzioni/php-database.md`).
- `alt=""` su immagini **di contenuto** (locandine, foto di prodotti).
- `meta keywords` presentato in relazione come azione SEO principale: i motori di ricerca principali lo ignorano.
- Utenti di prova con credenziali diverse da `admin`/`admin` e `user`/`user`.
- Non aggiornare `config.php` sul server dopo la copia dei file (errore frequentissimo).

## F. Indicazioni obsolete nel materiale degli anni passati

Se si consultano relazioni, guide o progetti vecchi, **ignorare**:

- XHTML Strict (oggi è richiesto HTML5 con sintassi XML);
- Perl, dati salvati in file XML, comando `consegna`;
- compatibilità con Internet Explorer 9 e il validatore AChecker;
- obbligo di funzionare con JS disattivato (vedi sezione B);
- `longdesc` (deprecato) e banner/badge di validazione da inserire nelle pagine.
