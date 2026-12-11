# Accessibilità

Fonte principale: slide "Accessibilità per il Web", checklist "Accessible Design Checklist" (AccessiCart) e "Checklist WCAG 2.1" (Hardgroup) fornite dalla prof.
**Obiettivo: WCAG 2.1/2.2 livello AA.** Il regolamento chiede un sito "accessibile a tutte le categorie di utenti": è un requisito bloccante.

## Principi

Un sito è accessibile quando è **P.O.U.R.** (in italiano "PURO"):
**P**ercepibile · **U**tilizzabile (Operable) · **C**omprensibile (Understandable) · **R**obusto.

Due principi di progettazione:
1. **Trasformazione elegante**: separare struttura e presentazione, fornire equivalenti testuali, non dipendere da un solo senso o da un hardware specifico (deve funzionare senza mouse, su schermi piccoli, in bianco e nero, con sintesi vocale).
2. **Contenuto comprensibile e navigabile**: linguaggio chiaro e semplice, navigazione coerente, orientamento in ogni pagina.

Categorie di utenti da considerare: disabilità visive (ciechi, ipovedenti, daltonici), uditive, motorie (solo tastiera, puntatori alternativi), cognitive e neurodivergenti (autismo, ADHD, dislessia, discalculia), utenti anziani, utenti con connessioni lente o dispositivi poco potenti, utenti non madrelingua, **disabilità situazionali** (sole sullo schermo, una mano occupata, in movimento).

## Checklist operativa

### Struttura e semantica (1.3.1, 2.4.6, 4.1.2)
- [ ] HTML semantico: `header`, `nav`, `main`, `footer`; heading in gerarchia logica, mai usati per l'aspetto.
- [ ] HTML valido (il criterio di robustezza parte da qui).
- [ ] Prima regola di ARIA: **se esiste un elemento HTML nativo, usa quello** (`<main>`, non `<div role="main">`; `<button>`, non `<div role="button">`).
- [ ] ARIA solo per ciò che l'HTML non esprime: `aria-label` per distinguere più `nav`, `aria-current="page"`, `aria-describedby` per descrizioni/errori, `aria-live`/`role="alert"` per messaggi dinamici, `aria-expanded` per menu a scomparsa.
- [ ] Mai `aria-hidden="true"` o `role="presentation"` su elementi che ricevono il focus.
- [ ] Ogni elemento interattivo ha un **nome accessibile** (label, testo, `alt`, `aria-label`).

### Lingua (3.1.1, 3.1.2)
- [ ] `lang="it"` su `<html>`.
- [ ] Parole/frasi in altre lingue marcate con `lang` (es. `<span lang="en">`).
- [ ] Abbreviazioni e sigle spiegate con `<abbr title="...">`.

### Navigazione e orientamento (2.4.x, 3.2.3, 3.2.4)
- [ ] **Link "Vai al contenuto"** come primo elemento focalizzabile (2.4.1).
- [ ] Ogni pagina ha un `<title>` unico e descrittivo (2.4.2).
- [ ] Breadcrumb in ogni pagina: risponde a "dove sono?".
- [ ] Menu principale identico per contenuto e posizione in tutte le pagine (3.2.3); stesse funzioni con stessi nomi (3.2.4).
- [ ] Link alla pagina corrente non presente (la voce è testo, non link).
- [ ] Testo dei link comprensibile anche fuori contesto (2.4.4).
- [ ] Gerarchia del sito ampia e poco profonda: ≤ 10 voci nel menu principale, ≤ 4–5 livelli.

### Tastiera e focus (2.1.1, 2.1.2, 2.4.3, 2.4.7, 2.4.11)
- [ ] **Tutto** è utilizzabile solo con tastiera (Tab, Shift+Tab, Invio, Spazio, frecce dove previsto).
- [ ] Nessuna trappola per la tastiera.
- [ ] Ordine di tabulazione logico = ordine del DOM (niente `tabindex` positivi).
- [ ] **Focus sempre visibile** e non coperto da altri elementi (header fissi, banner).
- [ ] Menu a tendina/a scomparsa utilizzabili da tastiera; nulla che compaia **solo** con hover.

### Testo e leggibilità (1.4.4, 1.4.12, 3.1.5)
- [ ] Linguaggio chiaro, frasi brevi, forma attiva e personale ("Abbiamo ricevuto la tua richiesta", non "La richiesta è stata ricevuta").
- [ ] Testi suddivisi in paragrafi brevi ed elenchi puntati; titoli che riassumono il contenuto.
- [ ] Indice Gulpease dei testi principali calcolato e riportato in relazione (vedi `docs/risorse.md`).
- [ ] Testo ridimensionabile al 200% senza perdita di contenuto o funzioni.
- [ ] Interlinea ≥ 1.5, testo allineato a sinistra, font leggibile.
- [ ] Numeri semplici: "20 €" e non "20,00 €"; numeri grandi a parole ("10 milioni"); "4 su 10" invece di "40%" quando possibile.
- [ ] Nessuna immagine di testo (1.4.5).

### Colore e contrasto (1.4.1, 1.4.3, 1.4.11)
- [ ] Contrasto testo/sfondo **≥ 4.5:1**; testo grande (≥ 18pt, o ≥ 14pt grassetto) **≥ 3:1**.
- [ ] Componenti UI e grafici informativi (bordi dei campi, icone, focus) **≥ 3:1** rispetto all'adiacente.
- [ ] Verificare il contrasto tra **tre colori** insieme: testo, link e sfondo.
- [ ] L'informazione **non è veicolata solo dal colore** (link sottolineati, errori con testo/icona, grafici con pattern o etichette).
- [ ] Niente riferimenti al colore o alla posizione nel testo ("premi il pulsante verde", "nel riquadro a destra") (1.3.3).
- [ ] Testare con simulatori di daltonismo (Color Oracle, Silktide).
- [ ] Avvisi importanti con un prefisso testuale: "ATTENZIONE: ...".

### Immagini e media (1.1.1, 1.2.x)
- [ ] `alt` significativi per le immagini di contenuto; `alt=""` o sfondo CSS per quelle decorative (usare l'albero decisionale W3C).
- [ ] Non fidarsi degli `alt` generati automaticamente.
- [ ] Grafici e infografiche con una descrizione testuale equivalente.
- [ ] Video con sottotitoli, audio con trascrizione, controlli accessibili da tastiera, mai autoplay.
- [ ] Il sito resta comprensibile **con le immagini disattivate**.

### Form (1.3.5, 3.3.1–3.3.4, 3.3.7, 3.3.8)
- [ ] Ogni campo con `<label>` associata; gruppi di radio/checkbox in `fieldset` + `legend`.
- [ ] **Placeholder mai al posto della label.**
- [ ] Campi obbligatori spiegati a parole, non solo con un asterisco.
- [ ] `autocomplete` corretto sui campi personali (1.3.5) e niente dati chiesti due volte (3.3.7).
- [ ] Errori: identificati, descritti con precisione e con un suggerimento per correggerli ("La data deve essere nel formato gg/mm/aaaa"), vicino al campo, collegati con `aria-describedby`, annunciati (`role="alert"`). Mai messaggi vaghi come "Errore nel form".
- [ ] I dati inseriti **non si perdono** in caso di errore: il form viene ripresentato precompilato.
- [ ] Azioni irreversibili (cancellazione) con **conferma** e/o possibilità di annullare (3.3.4).
- [ ] Nessun timeout per la compilazione; niente CAPTCHA (3.3.8: autenticazione accessibile, permettere il copia-incolla della password).
- [ ] Chiedere solo i dati che servono davvero (serve davvero il genere?); accettare caratteri internazionali e nomi molto corti o molto lunghi.

### Interazione e movimento (2.2.2, 2.3.1, 2.5.8)
- [ ] Nessun contenuto che si muove, lampeggia o si aggiorna da solo senza possibilità di fermarlo.
- [ ] Mai più di 3 lampeggiamenti al secondo.
- [ ] Rispetto di `prefers-reduced-motion`.
- [ ] Bersagli cliccabili **≥ 24×24 px**.
- [ ] Nessun pop-up, audio/video in autoplay o distrattori (importante per ADHD e autismo).

### Robustezza / degradazione elegante
- [ ] Il sito funziona **senza CSS** (contenuti in ordine logico e comprensibili).
- [ ] Con JavaScript disattivato contenuti e CRUD restano disponibili (scelta nostra; dal 2022 la prof non lo richiede più, ma il JS non deve generare i contenuti). In relazione non presentarlo come prova di accessibilità.
- [ ] Il sito funziona su browser diversi, vecchi e nuovi, e con browser testuali (Lynx).

## Neurodivergenza (dalle slide)

- **Autismo**: layout minimale, testo conciso, navigazione prevedibile; niente autoplay, linguaggio astratto o figure retoriche complesse.
- **ADHD**: gerarchia visiva chiara, compiti suddivisi in passi brevi, titolazione corretta, elenchi puntati; niente distrattori (pop-up, autoplay, troppi link).
- **Dislessia**: font accessibili, interlinea ≥ 1.5, buon contrasto, immagini di supporto al testo.

## Test da fare (e da documentare in relazione)

Gli strumenti automatici trovano solo una parte dei problemi: servono anche **test manuali**.

1. Validazione HTML e CSS (W3C).
2. Strumenti automatici: WAVE, axe DevTools, Lighthouse, **Total Validator** (raccomandato sempre dalla prof: versione Basic, non "Test"; per le pagine dietro login estensione in modalità "Send DOM"). Annotare ogni **falso positivo** con la motivazione: va spiegato in relazione.
3. Navigazione solo da tastiera su tutte le pagine e tutti i form.
4. Screen reader: NVDA (Windows) e/o VoiceOver (macOS/iOS), TalkBack (Android).
5. CSS disattivato, immagini disattivate; JS disattivato per contenuti e CRUD.
6. Zoom 200% e larghezza 320px.
7. Simulazione daltonismo e controllo contrasti, compresi **link visitati e non visitati** (anche nel menu): riportare i valori in una tabella della relazione.
8. Browser diversi (Chrome, Firefox, Safari, Edge) e dispositivi reali (smartphone, tablet).
9. Leggibilità dei testi (Gulpease).
10. Se possibile, test con utenti reali (anche con disabilità).
