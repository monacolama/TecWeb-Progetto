# Convenzioni HTML

Fonte principale: slide "Il linguaggio HTML", "SEO", "Accessibilità".

## Sintassi: HTML5 con regole XML

Ogni pagina (anche quella prodotta dal PHP) deve essere XML ben formato **e** HTML5 valido.

- Tag e attributi **in minuscolo**.
- **Tutti i tag chiusi**, nell'ordine corretto. Elementi vuoti autochiusi con spazio: `<br />`, `<img ... />`, `<input ... />`, `<meta ... />`, `<link ... />`, `<hr />`.
- Elementi non vuoti sempre con apertura e chiusura, anche se privi di contenuto: `<p></p>`, `<script src="..."></script>`.
- Valori degli attributi **sempre tra virgolette doppie**.
- **Ogni attributo ha un valore**: `required="required"`, `checked="checked"`, `selected="selected"`, `disabled="disabled"`, `readonly="readonly"`, `defer="defer"`.
- Un elemento in linea **non** può contenere un elemento di blocco.
- Caratteri speciali come entità: `&amp;` (sempre, anche negli URL: `?a=1&amp;b=2`), `&lt;`, `&gt;`, `&quot;`. Preferire UTF-8 diretto per le lettere accentate. Le entità HTML con nome come `&nbsp;`, `&egrave;`, `&euro;` **non esistono in XML**: usare il carattere diretto o il codice numerico (`&#160;`).
- Nei commenti HTML non scrivere mai `--`.
- `id` univoci nella pagina, iniziano con una lettera, niente spazi né punteggiatura.

**Come verificarlo:** il Nu Validator controlla la validità HTML5; per la **buona formazione XML** usare in più il Nu Validator con l'opzione _Parser: "XML; don't load external entities"_, oppure da terminale `xmllint --noout pagina.html` sull'HTML generato (salvare l'output del PHP con "Salva pagina" o `curl`).

## Scheletro di pagina

```html
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Titolo specifico della pagina - Nome del sito</title>
    <meta name="description" content="Descrizione breve con parole chiave, max 145 caratteri." />
    <meta name="keywords" content="parola1, parola2, parola3" />
    <meta name="author" content="Nomi del gruppo" />
    <link rel="stylesheet" href="css/style.css" media="screen" />
    <link rel="stylesheet" href="css/print.css" media="print" />
    <link rel="icon" href="images/favicon.ico" />
    <script src="js/script.js" defer="defer"></script>
</head>
<body>
    <a class="skip-link" href="#content">Vai al contenuto</a>
    <header>
        <!-- logo / nome del sito -->
        <nav id="menu" aria-label="Menu principale">
            <ul>
                <li id="current-link" aria-current="page">Home</li>
                <li><a href="events.php">Eventi</a></li>
            </ul>
        </nav>
    </header>
    <nav id="breadcrumb" aria-label="Percorso">
        <p>Ti trovi in: <span lang="en">Home</span></p>
    </nav>
    <main id="content" tabindex="-1">
        <h1>Titolo principale della pagina</h1>
        ...
    </main>
    <footer>
        ...
    </footer>
</body>
</html>
```

- **Non** usare `maximum-scale` o `user-scalable=no` nel viewport: impedirebbe lo zoom (WCAG 1.4.4).
- Tutti i percorsi sono **relativi** (`css/style.css`, mai `/css/style.css`).
- Il prologo XML `<?xml ...?>` **non** si usa (molti browser lo gestiscono male).
- `tabindex="-1"` su `main` permette al link "Vai al contenuto" di spostare davvero il focus (slide Accessibilità, p.60).
- Le pagine generate dal PHP vanno validate **così come arrivano al browser**; per quelle dietro login (area utente, area admin) usare Total Validator con l'estensione in modalità "Send DOM" (vedi `docs/errori-noti.md`, sezione C).

## Markup semantico

- Struttura: `header`, `nav`, `main` (uno per pagina), `footer`, `section`, `article`, `aside`. Usare `div` solo quando serve un contenitore per motivi di stile/script senza significato.
- Non usare `section`/`article` solo per lo stile.
- **Intestazioni**: un solo `h1` per pagina, gerarchia senza salti (`h1` → `h2` → `h3`). Scegliere il livello per la **struttura**, non per l'aspetto: l'aspetto si cambia con il CSS. Niente `<p class="titolo">` al posto di un heading. Il sottotitolo di un `header` è un `<p>`, non un `h2`.
- Verificare la struttura con un outliner (es. estensione HeadingsMap) o con Silktide.
- Enfasi con `em` e `strong`, **mai** `b`, `i`, `u` per aspetto visivo.
- Citazioni: `blockquote` (blocco), `q` (in linea), `cite` = titolo di un'opera (in HTML5).
- `abbr` con `title` per abbreviazioni e sigle (al primo uso almeno). `acronym` non esiste in HTML5.
- `time datetime="2027-02-10"` per date; `address` per contatti; `figure` + `figcaption` per figure con didascalia.
- `<br />` solo per a capo con significato (indirizzi, poesie), mai per creare spazio.
- **Lingua**: ogni parola o frase in lingua diversa dall'italiano va marcata, es. `<span lang="en">Home</span>`, `<span lang="en">password</span>` (escluse le parole straniere entrate nel dizionario italiano, a giudizio del gruppo — essere coerenti).

## Tag da NON usare

Presentazionali o obsoleti: `font`, `center`, `b`, `i`, `u`, `big`, `tt`, `strike`, `marquee`, `blink`, `frame`, `frameset`, `applet`, `embed` (usare `object`), attributi `align`, `bgcolor`, `border`, `width/height` per il layout. `iframe` e `small` sono ammessi in HTML5 ma da usare solo se davvero necessari.

## Navigazione

- Il menu è una **lista di link** (`ul > li > a`) dentro `nav`, con `id` per il CSS.
- La voce della **pagina corrente non è un link** (es. `<li id="current-link">`), così non si creano link circolari.
- **Breadcrumb** in ogni pagina ("Ti trovi in: Home &gt;&gt; Eventi &gt;&gt; Dettaglio").
- Link adiacenti separati almeno da uno spazio.
- Nelle pagine lunghe, link **"Torna su"** verso l'inizio della pagina.
- Il logo, con `alt` che riporta il nome del sito, porta alla home (convenzione esterna); nella home non è un link. Se lo stesso link compare due volte di seguito (logo e voce "Home"), motivarlo in relazione.
- Testo dei link **significativo fuori contesto**: mai "clicca qui", "leggi di più" senza specificare cosa. Se serve, completare con testo visibile solo agli screen reader (classe `sr-only`).
- Link a file: indicare formato e peso, es. "Regolamento (PDF, 120 KB)".
- Evitare pop-up e `target="_blank"`; se proprio necessario, avvisare nel testo del link.
- `tabindex` solo `0` o `-1`; non forzare l'ordine con valori positivi (l'ordine del DOM deve già essere logico). `accesskey` solo se documentato e senza conflitti.

## Immagini

- Con `<img>` solo le immagini **di contenuto**; quelle decorative/di layout vanno come `background-image` nel CSS (oppure `alt=""`).
- `alt` sempre presente, **descrittivo dello scopo** e terminato con un punto (indicazione della prof). Non iniziare con "Immagine di…".
- `alt` breve: **sotto i 75 caratteri** (soglia indicata a lezione e usata nelle relazioni dei progetti passati); se serve una descrizione più lunga, va nel testo della pagina.
- Con `figure` + `figcaption` le slide (HTML, p.67) dicono che l'`alt` non è indispensabile: per scelta nostra lo mettiamo comunque, breve e senza ripetere la didascalia.
- `width` e `height` dichiarati per evitare spostamenti del layout.
- `loading="lazy"` solo per le immagini sotto la piega (non quelle visibili subito).
- Niente immagini con testo dentro; niente mappe immagine.
- `picture`/`srcset` per immagini responsive se utile.
- Formati leggeri (WebP/JPG ottimizzati, SVG per icone).

## Tabelle (solo dati tabellari)

```html
<p id="table-desc" class="sr-only">La tabella elenca ... Ogni riga descrive ...</p>
<table aria-describedby="table-desc">
    <caption>Titolo della tabella</caption>
    <thead>
        <tr><th scope="col">Nome</th><th scope="col">Data</th></tr>
    </thead>
    <tbody>
        <tr><th scope="row">...</th><td data-title="Data">...</td></tr>
    </tbody>
</table>
```

- Sempre `caption`, `th` con `scope` (`col`, `row`, `colgroup`, `rowgroup`), `thead`/`tbody`/`tfoot`.
- Per tabelle complesse: `headers` + `id`, `abbr` per intestazioni lunghe.
- `summary` è obsoleto: usare `aria-describedby`.
- Tabelle responsive: attributo `data-title` su ogni cella + CSS che le linearizza su schermi piccoli (tecnica di A. Gustafson, vedi `docs/convenzioni/css.md`).

## Form

- `<form action="..." method="post">` per inviare/modificare dati; `get` solo per letture/ricerche.
- Raggruppare con `fieldset` + `legend`.
- Ogni campo ha una `<label for="id">`; il `placeholder` è solo un suggerimento, **mai** al posto della label.
- Indicare i campi obbligatori **nel testo** ("I campi con * sono obbligatori") e con `required="required"` / `aria-required="true"`.
- Usare i `type` corretti (`email`, `tel`, `number`, `date`, `url`, `search`, `password`) e gli attributi `maxlength`, `min`, `max`, `pattern`, `autocomplete` (es. `given-name`, `family-name`, `email`, `username`, `current-password`, `new-password`).
- `textarea` con `rows` e `cols` (obbligatori in sintassi rigorosa) e apertura/chiusura.
- Upload file: `enctype="multipart/form-data"` e `method="post"`.
- Pulsanti: `<button type="submit">` o `<input type="submit" />`; mai `div` o `a` usati come bottoni.
- Messaggi di errore: vicino al campo, testuali e specifici, collegati con `aria-describedby`, annunciati con `role="alert"` o `aria-live`. Vedi `docs/convenzioni/accessibilita.md` e `docs/convenzioni/javascript.md`.

## Multimedia (se presente)

- `audio`/`video` con `controls`, più `source` e testo alternativo dentro il tag.
- Mai `autoplay`. Video con sottotitoli (`track`), audio con trascrizione.
- `canvas` solo se indispensabile, con contenuto alternativo: non è accessibile agli screen reader.
