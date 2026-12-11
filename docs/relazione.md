# Relazione — struttura e appunti di lavoro

La relazione illustra **progettazione, realizzazione e test** e il **ruolo di ciascun componente**. Annotare qui le decisioni **mentre** si sviluppa: a fine progetto non le ricorderemo.

Lunghezza indicativa: **12–20 pagine** (le relazioni dei progetti valutati 30 negli ultimi anni ne hanno tra 11 e 17). Non è un requisito della prof: conta che ogni scelta sia motivata.

## Prima pagina (OBBLIGATORIA, pena esclusione/penalizzazione)

- Titolo del progetto e nomi/matricole dei 4 componenti
- **Indirizzo web del sito:** `http://tecweb.studenti.math.unipd.it/[login]/` _(verificare l'URL esatto)_
- **Utente amministratore:** login `admin` — password `admin`
- **Utente semplice:** login `user` — password `user`
- Eventuali altre coppie login/password, **una per ogni classe di utenza**
- **Email del referente:** _[...]_

## Indice proposto

> Da non scrivere: "il sito è accessibile perché funziona con JavaScript disattivato" (indicazione della prof, vedi `docs/errori-noti.md`).

1. **Introduzione** — tema, scopo del sito, contesto.
2. **Analisi dei requisiti**
   - Categorie di utenti e loro caratteristiche (età, competenze, dispositivi, esigenze di accessibilità), obiettivi per ciascuna.
   - Ricerche sui motori di ricerca a cui il sito deve rispondere e parole chiave scelte (tabella da `docs/convenzioni/seo-contenuti-ux.md`).
   - Funzionalità richieste per ciascuna classe di utenza.
3. **Progettazione**
   - Architettura dell'informazione: schema organizzativo e struttura scelti, mappa del sito, profondità/ampiezza.
   - Layout e scelte grafiche: schema a tre pannelli, palette con **tabella dei contrasti** (testo, link, link visitato, sfondo), font (e perché accessibili), responsive/mobile first e breakpoint.
   - Screenshot delle pagine principali in versione desktop, mobile e stampa.
   - Database: schema E-R / logico, normalizzazione (perché è in 3NF).
   - Convenzioni adottate (riassunto di `docs/regole-progetto.md`).
4. **Realizzazione**
   - HTML: struttura delle pagine, sintassi XML, template.
   - CSS: organizzazione dei fogli, Flex/Grid, variabili, stampa, preferenze utente.
   - JavaScript: cosa fa, progressive enhancement, validazione client.
   - PHP: gestione template, CRUD, validazione server, sicurezza (SQL injection, XSS, password, sessioni).
5. **Accessibilità** — scelte fatte per ogni categoria di utenti, criteri WCAG rispettati, eventuali limiti noti.
6. **SEO** — azioni intraprese per migliorare il ranking (title, description, heading, alt, struttura, velocità, contenuti...). Non presentare `meta keywords` come azione principale: i motori di ricerca principali lo ignorano.
7. **Test**
   - Validazione HTML/CSS (esito).
   - Strumenti automatici (WAVE, axe, Lighthouse, Total Validator): risultati e correzioni.
   - Test manuali: tastiera, screen reader, CSS/JS/immagini disattivati, zoom 200%, daltonismo.
   - Browser e dispositivi provati (tabella).
   - Indice Gulpease dei testi principali.
   - **Falsi positivi** dei validatori: elencati uno per uno, con il motivo per cui non sono errori.
   - Problemi trovati e come sono stati risolti.
   - **Limiti noti e criticità** rimasti, dichiarati onestamente (meglio dirlo noi che farlo trovare in correzione).
8. **Installazione** — eventuali operazioni particolari (import del dump, configurazione DB).
9. **Organizzazione del lavoro** — ruolo di ciascun componente **elencato per persona** (HTML, CSS, JS, PHP, DB, test, relazione), divisione dei compiti, strumenti di collaborazione.
10. **Conclusioni / sviluppi futuri**

---

## Appunti da compilare durante lo sviluppo

### Tema e utenti
- Tema: _[...]_
- Classi di utenti: _[...]_

### Decisioni prese (data — decisione — motivo — chi)
- _[...]_

### Test eseguiti (data — strumento/test — esito — correzione)
- _[...]_

### Ruoli dei componenti
| Componente | Ruolo principale | Pagine / file curati |
|---|---|---|
| _[...]_ | _[...]_ | _[...]_ |
