# 4. Realizzazione

> **GUIDA** (da togliere) – Gli appunti in fondo descrivono scelte **già presenti** nel codice iniziale: controllare che valgano ancora prima di usarli.

## 4.1 HTML

> **GUIDA** (da togliere) – Scrive: **D** – circa 0,5 pagine
> - Quali elementi semantici usiamo e per cosa?
> - Come garantiamo la sintassi XML anche nelle pagine generate dal PHP?
> - Come segnaliamo le parole straniere, a partire da "cinnamon roll"?

## 4.2 CSS

> **GUIDA** (da togliere) – Scrive: **A** – circa 1 pagina
> - Come sono organizzati i fogli di stile? A cosa servono le variabili?
> - Dove usiamo Flex e dove Grid, e perché proprio lì? (il regolamento li valuta molto positivamente)
> - Cosa cambia nella stampa? Le immagini sono ridotte?
> - Come si distinguono link visitati e stati dei pulsanti?

## 4.3 JavaScript

> **GUIDA** (da togliere) – Scrive: **B** – circa 1 pagina
> - Cosa fa il JavaScript e cosa invece resta all'HTML e al PHP?
> - Come funziona il controllo di un form, dal click su "Invia" al messaggio di errore?
> - Come evitiamo che un form non valido parta al primo invio?

## 4.4 PHP

> **GUIDA** (da togliere) – Scrive: **C** – circa 1 pagina
> - Come si costruisce una pagina a partire dai template?
> - Come funzionano inserimento, modifica e cancellazione? (un esempio completo, es. la recensione)
> - Come controlliamo i dati sul server? Cosa vede l'utente in caso di errore?
> - Come proteggiamo il sito da SQL injection e XSS? Come gestiamo password, sessioni e permessi?

## Appunti

- 4.1: la voce del menu della pagina corrente è testo, non un link, per evitare link circolari (`buildMenu()` in `php/page.php`).
- 4.1: il primo elemento di ogni pagina è il link "Vai al contenuto" (`templates/layout.html`).
- 4.2: `style.css` vale solo per lo schermo e `print.css` solo per la stampa, che così riparte da zero senza `!important`.
- 4.2: la voce corrente del menu si distingue per grassetto e bordo, non solo per il colore.
- 4.4: la struttura HTML delle pagine sta nei template; il PHP riempie i segnaposto di `templates/layout.html` con `buildPage()` e genera solo le parti che cambiano, come le voci del menu.
- 4.4: tutto ciò che viene dagli utenti passa da `e()` prima di finire in pagina (protezione da XSS).
- _[...]_
