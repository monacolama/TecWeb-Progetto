# Checklist di consegna

Da ripassare **tutta** prima della scadenza. Un solo punto mancante delle specifiche tecniche = progetto insufficiente.

## Specifiche tecniche (bloccanti)

- [ ] Tutte le pagine (output reale del PHP, non solo i template) **valide HTML5** e **XML ben formate**
- [ ] Le pagine degradano in modo elegante: OK senza CSS, senza JS, senza immagini
- [ ] Layout **solo in CSS**, nessun framework, nessuna tabella di layout; Flex/Grid usati correttamente
- [ ] **Nessuno** `style=""`, `<style>`, `on*=""`, `<script>` inline in nessuna pagina
- [ ] Accessibilità verificata (vedi checklist in `docs/convenzioni/accessibilita.md`): tastiera, screen reader, contrasti, form
- [ ] Contenuti facilmente reperibili: menu coerente, breadcrumb, struttura piatta
- [ ] Inserimento, **visualizzazione**, **modifica** e **cancellazione** di dati utente via PHP funzionanti
- [ ] Almeno un campo di **testo libero**
- [ ] Validazione input **lato client (JS)** e **lato server (PHP)** su tutti i form
- [ ] Dati salvati nel **database**, schema normalizzato
- [ ] Funziona su browser diversi e su schermi da 320px a desktop grande

## Regole di consegna

- [ ] Utenti `admin`/`admin` e `user`/`user` presenti e funzionanti sul server
- [ ] **Solo link relativi** (cercare nel codice `href="/`, `src="/`, `action="/`, `Location: /`, `localhost`, `http://`)
- [ ] Permessi corretti sui file sul server (file 644, cartelle 755) e PHP eseguito correttamente
- [ ] Sito installato su `tecweb.studenti.math.unipd.it` nella home del componente scelto e provato **da un'altra rete**
- [ ] Database del server popolato (import del dump) e connessione funzionante con `localhost`
- [ ] Nessun errore/warning PHP visibile nelle pagine
- [ ] Relazione con **prima pagina** completa: admin, user, indirizzo web, password per ogni classe di utenza, email del referente
- [ ] Relazione con analisi utenti, ricerche/keyword, azioni SEO, progettazione, realizzazione, test, ruoli
- [ ] **Zip per Moodle** con: tutti i file presenti sull'account tecweb + **dump del database** + **relazione**
- [ ] Zip caricato dal **referente** **entro la scadenza**
- [ ] Per il bonus: consegna nella sessione di **Febbraio**

## Controlli finali consigliati

- [ ] Pipeline "Controlli automatici" verde sull'ultimo commit di `main`
- [ ] Nessun link rotto (controllo manuale o con strumento automatico)
- [ ] `<title>` e `meta description` unici in ogni pagina
- [ ] Pagine 404/500 personalizzate
- [ ] Testi riletti (refusi, parti in inglese marcate con `lang`)
- [ ] Rimosse pagine/file di prova, `var_dump`, `console.log`, codice commentato inutile
- [ ] Ogni componente sa spiegare tutte le parti del codice (possibile orale)
