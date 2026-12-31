# Regole del progetto di Tecnologie Web (UniPD, prof.ssa Gaggi)

Regole, vincoli e convenzioni che **tutto il gruppo** segue sempre. Le convenzioni di dettaglio sono in `docs/convenzioni/`, regolamento, relazione e checklist in `docs/` (tabella in fondo).

---

## 1. Il progetto in breve

- Sito web realizzato da un **gruppo di 4 persone**, valutato dalla prof.ssa Ombretta Gaggi.
- **Tema del sito:** pasticceria specializzata in cinnamon roll di vari gusti, con spedizione. L'ordine è simulato, con pagamento alla consegna: il sito non chiede mai dati di carta.
- **Nome del sito:** _[DA DECIDERE]_ — aggiornare qui, nel README e in `docs/relazione/01-introduzione.md` appena scelto.
- **Componenti del gruppo, ruoli e referente:** vedi `docs/divisione-lavoro.md`.
- **Consegna:** 4 febbraio 2027, sessione di Febbraio (dà **+2 punti bonus** se il progetto è ≥ 18).
- Il voto del progetto vale fino al **30 settembre 2027**; entro quella data va superato anche lo scritto.

> ⚠️ **Il mancato rispetto anche di UNA sola specifica tecnica rende il progetto insufficiente.**
> Un progetto insufficiente va rifatto **da zero**, senza riutilizzare codice. Nel dubbio, scegli sempre l'opzione più conforme.

---

## 2. Vincoli NON negoziabili (dal regolamento)

Ogni modifica deve rispettarli tutti. Se una richiesta li viola, **fermati e segnalalo** invece di eseguirla.

1. **HTML5 con sintassi XML**: pagine ben formate (tag minuscoli, tutti chiusi, `<br />`, attributi tra `"`, ogni attributo con valore). Le pagine devono **degradare in modo elegante**.
2. **Layout solo in CSS puro** (CSS2/CSS3). Flex e Grid, usati bene e con criterio, sono valutati molto positivamente. **Niente framework CSS** (Bootstrap, Tailwind…), niente preprocessori in consegna, **niente tabelle per il layout**.
3. **Completa separazione** tra contenuto (HTML), presentazione (CSS) e comportamento (JS):
   nessun attributo `style`, nessun `<style>` nelle pagine, nessun `onclick`/`on*` nell'HTML, nessun `<script>` inline. Solo file esterni.
4. **Accessibile a tutte le categorie di utenti** (target: WCAG 2.1/2.2 livello AA). Vedi `docs/convenzioni/accessibilita.md`.
5. **Contenuti facilmente reperibili** da qualsiasi utente: architettura dell'informazione chiara, navigazione coerente, breadcrumb.
6. **PHP per raccogliere e pubblicare dati inseriti dagli utenti**, con **modifica e cancellazione** (CRUD completo).
7. Tra gli input c'è **almeno un campo di testo libero** (`<textarea>`).
8. **Controllo dell'input sia lato client (JS) che lato server (PHP)**. Il server non si fida mai del client.
9. Dati salvati in un **database** (MySQL/MariaDB), preferibilmente **in forma normale** (almeno 3NF).
10. Sito **indipendente da browser e dimensione dello schermo** (responsive, mobile first).
11. **Solo link relativi** (mai `/percorso` assoluto né `http://localhost/...`): il sito deve funzionare in qualsiasi cartella/server.
12. Utenti per la correzione: **`admin` / `admin`** (amministratore) e **`user` / `user`** (utente semplice), se le rispettive classi esistono.
13. File PHP con **permessi corretti** sul server (file 644, cartelle 755 — da verificare su tecweb).

---

## 3. Stack e scelte del gruppo

| Area | Scelta | Note |
|---|---|---|
| Markup | HTML5, sintassi XML (polyglot) | Validare con W3C Nu Validator |
| Stile | CSS3 puro, Flexbox/Grid, variabili CSS, media queries | Un foglio `screen` + uno `print` |
| Comportamento | **JavaScript vanilla**, nessuna libreria | Contenuti e CRUD passano da HTML + PHP e funzionano anche senza JS (scelta nostra: dal 2022 la prof non lo richiede più); il JS non genera mai contenuti |
| Server | PHP 8.4.27 su Debian 13 (configurazione del server tecweb pubblicata su Moodle, novembre 2025) | Nessun framework PHP; la pipeline usa PHP 8.4, come il server: le funzioni deprecate emergono già nei controlli |
| Database | MariaDB 11.8.6 sul server, via **MySQLi** con **prepared statements** | DB già creato sul server, nome = login; la pipeline usa la stessa versione |
| Template | Pagine HTML separate dal PHP; il PHP le legge e sostituisce i segnaposto | Vedi `docs/convenzioni/php-database.md` |
| Lingua del codice | **Inglese** per nomi di file, variabili, funzioni, classi/id CSS, commenti | Il **contenuto** del sito è in italiano |

Non aggiungere dipendenze esterne (CDN, librerie, font remoti, analytics) senza che il gruppo lo decida esplicitamente.

### Struttura delle cartelle

```
/
├── index.php                # pagine pubbliche (*.php) nella radice
├── templates/               # HTML con segnaposto {{NAME}}: layout.html (comune) + un frammento per pagina
├── php/                     # logica: config.php (NON in git), db.php, page.php, utils.php
├── css/
│   ├── style.css            # stile schermo (mobile first + media queries)
│   └── print.css            # stile di stampa
├── js/
│   └── script.js            # unico file JS, caricato con defer
├── images/                  # immagini ottimizzate (webp/jpg/png/svg)
├── db/
│   ├── schema.sql           # creazione tabelle + utenti admin/user
│   └── dump.sql             # dump da consegnare (generato a fine progetto)
├── scripts/                 # check.sh (controlli), deploy.sh (pubblicazione su tecweb)
├── .github/                 # controlli automatici su GitHub (workflows/checks.yml, pa11yci.json)
├── docs/                    # regole, convenzioni, regolamento, relazione, checklist (non vanno sul server)
└── README.md
```

### Comandi utili

- Server locale: `php -S localhost:8000` dalla radice, poi http://localhost:8000/
- Controlli automatici (sintassi PHP, link relativi, codice inline, errori noti della prof, output delle pagine): `scripts/check.sh`; utenti `admin`/`user` nel DB: `php scripts/check-users.php`
- Su GitHub, a ogni push e pull request, la pipeline "Controlli automatici" esegue `check-users.php` e `check.sh` più validazione HTML/CSS, accessibilità (pa11y) e link rotti: una pull request si unisce a `main` solo con tutti i controlli verdi
- Pubblicazione su tecweb: `scripts/deploy.sh` (richiede l'alias `tecweb` in `~/.ssh/config`, vedi README)
- Nuova pagina: crea `templates/<nome>.html` (solo contenuto di `main`) + `<nome>.php` che chiama `buildPage()`, poi aggiungi la voce in `MENU_ITEMS` in `php/page.php`

---

## 4. Checklist rapida per ogni modifica

**HTML**
- [ ] Ben formato in sintassi XML e valido (Nu Validator, nessun errore)
- [ ] Markup semantico (`header`, `nav`, `main`, `footer`, `section`, `article`, `aside`), un solo `h1`, gerarchia titoli senza salti
- [ ] `lang="it"` su `<html>`; parole straniere marcate (`<span lang="en">`); abbreviazioni con `<abbr title="...">`
- [ ] Immagini di contenuto con `alt` significativo; decorative come sfondo CSS o `alt=""`
- [ ] `<title>` unico (≤ 55–60 caratteri, dal particolare al generale) e `meta description` (≤ 145 caratteri)
- [ ] Nessuno stile o script inline; link solo relativi

**CSS**
- [ ] Nessun framework; unità relative (`rem`, `em`, `%`) per testi e spaziature
- [ ] Contrasto ≥ 4.5:1 (testo normale), ≥ 3:1 (testo grande e componenti UI)
- [ ] `:focus` sempre visibile; stati hover/focus non basati solo sul colore
- [ ] Funziona da 320px a schermi grandi; zoom al 200% senza perdita di contenuto
- [ ] Rispetta `prefers-reduced-motion` (ed eventualmente `prefers-color-scheme`)
- [ ] Link visitati (`:visited`) distinti **ovunque**, menu compreso; pulsanti con stati hover/focus/active
- [ ] `print.css` riparte da zero, senza `!important`, immagini ridotte

**JS**
- [ ] File esterno, `addEventListener`, nessun `on*` nell'HTML
- [ ] Lo stile si cambia solo con `classList`, **mai** con `element.style`
- [ ] Un form non valido è bloccato **al primo** tentativo di invio
- [ ] Contenuti e CRUD restano utilizzabili con JS disattivato (scelta nostra)
- [ ] Controlla che gli elementi esistano prima di usarli

**PHP / DB**
- [ ] Validazione **server** di ogni input (anche se c'è quella client)
- [ ] Query solo con **prepared statements**; output sempre con `htmlspecialchars`
- [ ] Password con `password_hash` / `password_verify`; aree riservate protette da sessione
- [ ] Messaggi di errore chiari per l'utente, mai dettagli tecnici in pagina
- [ ] Con errori di validazione il form è ripresentato con **tutti** i valori inseriti (anche i numeri)

**Accessibilità / tastiera**
- [ ] Tutto raggiungibile e utilizzabile da tastiera, ordine di tabulazione logico
- [ ] Form: `label` associata a ogni campo, errori testuali e annunciati, placeholder mai al posto della label

---

## 5. Documentazione di dettaglio

| File | Quando leggerlo |
|---|---|
| `docs/convenzioni/html.md` | Prima di scrivere o modificare markup e template |
| `docs/convenzioni/css.md` | Prima di scrivere o modificare fogli di stile e layout |
| `docs/convenzioni/accessibilita.md` | Sempre, per qualsiasi cosa visibile o interattiva |
| `docs/convenzioni/javascript.md` | Prima di scrivere JS (validazione client, interazioni) |
| `docs/convenzioni/php-database.md` | Prima di scrivere PHP, query, schema del DB, login |
| `docs/convenzioni/seo-contenuti-ux.md` | Per titoli, testi, navigazione, struttura del sito, SEO |
| `docs/errori-noti.md` | Prima di iniziare e prima di ogni consegna: errori segnalati dalla prof e lezioni dagli anni passati |
| `docs/requisiti-esame.md` | Regolamento ufficiale. In caso di dubbio su cosa è obbligatorio |
| `docs/risorse.md` | Strumenti di test, validatori, risorse consigliate dalla prof |
| `docs/divisione-lavoro.md` | Prima di iniziare: chi fa cosa, decisioni da prendere insieme, fasi, bozza del database, glossario |
| `docs/relazione.md` | Prima di scrivere la relazione: come si scrive e chi cura ogni sezione. I testi e gli appunti stanno in `docs/relazione/` |
| `docs/checklist-consegna.md` | Prima di ogni consegna su tecweb e Moodle |
