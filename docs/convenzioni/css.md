# Convenzioni CSS

Fonte principale: slide "CSS", "Principi di Web Design", "Accessibilità".

## Regole di base

- **Solo CSS puro**, in file esterni (`css/style.css`, `css/print.css`). Niente framework, niente CDN, niente preprocessori nel codice consegnato.
- **Nessuno stile inline** (`style="..."`) e nessun blocco `<style>` nelle pagine, nemmeno generato dal PHP.
- Un solo file principale per lo schermo (più `print.css`): meno richieste, rendering più veloce.
- Ogni dichiarazione termina con `;`, anche l'ultima del blocco.
- Nomi di classi e id **in inglese, in kebab-case**, che descrivono la **funzione** e non l'aspetto: `.error-message`, `#main-menu`, non `.red-text`, `.big`, `.left`.
- Preferire le classi agli id per lo stile; gli id servono per ancore, label e JS.
- Organizzare il file in sezioni commentate: variabili → reset/base → tipografia → layout → componenti → form → utilità (`.sr-only`, `.skip-link`) → media queries.
- Validare con il W3C CSS Validator (jigsaw).

## Variabili

Definire colori, font e spaziature in `:root` e riusarli ovunque:

```css
:root {
    --text-color: #1f2328;
    --bg-color: #fdfdfb;
    --link-color: #0b5394;
    --link-visited-color: #6a3d9a;
    --focus-color: #b35c00;
    --error-color: #a4161a;
    --font-body: Verdana, "Segoe UI", Tahoma, sans-serif;
    --space: 1rem;
}
```

> I colori sopra sono **esempi**: la palette definitiva va scelta dal gruppo e **verificata** con un controllore di contrasto (vedi `docs/risorse.md`). Evitare nero puro su bianco puro.

## Unità di misura

- Testo: `rem`/`em` (o `%` sul `body`), **mai `px` per `font-size`**, così rispetta le preferenze dell'utente e lo zoom.
- Larghezze e layout: `%`, `fr`, `rem`, `vw` con moderazione; `max-width` per limitare la lunghezza delle righe (blocchi di testo < ~1000px, circa 60–80 caratteri per riga).
- `px` accettabili per bordi sottili, ombre, `print.css` può usare `pt`.

## Tipografia leggibile

- Font sans-serif leggibili, con x-height alta e lettere ben distinte (I l 1, O 0). Fornire sempre uno **stack di fallback** che termina con la famiglia generica.
- Font esterni solo con `@font-face` da file **locali** al progetto e con licenza che lo consenta.
- `line-height` ≥ 1.5 per il corpo del testo; spaziatura tra paragrafi ≥ 2 volte la dimensione del font (WCAG 1.4.12).
- Testo **allineato a sinistra**; evitare `justify` (crea "fiumi" bianchi, difficile per la dislessia).
- Niente testo tutto maiuscolo per paragrafi lunghi, niente sottolineatura per ciò che non è un link, niente testo lampeggiante o scorrevole.

## Layout

- **Flexbox** per disposizioni monodimensionali (menu, liste di card, allineamenti); **Grid** per layout bidimensionali della pagina. Valutati molto positivamente se usati correttamente.
- **Non** usare tabelle o `display: table` per il layout.
- **Non** sostituire liste semantiche con una serie di `div` solo per comodità di layout.
- **Ordine visivo = ordine del DOM**: non riordinare con `order`, `grid-area` o `flex-direction: row-reverse` in modo che la tabulazione diventi incoerente (la tastiera segue il DOM).
- Ricorda il **box model**: `width` non include padding e bordi, a meno di `box-sizing: border-box` (consigliato su tutti gli elementi).
- `float` solo per far scorrere il testo attorno a un'immagine, non per il layout della pagina.
- `@supports (display: grid)` se si vuole un fallback per browser vecchi.

## Responsive: mobile first

- Scrivere prima lo stile per schermi piccoli, poi aggiungere `@media screen and (min-width: ...)`.
- Breakpoint indicativi dalle slide: **320, 480, 600, 768, 1024, 1200 px** — usarne pochi, dove il layout "si rompe", e preferibilmente in `em`.
- Considerare **portrait e landscape** (`orientation`), schermi molto grandi e la **stampa**.
- Su mobile: navigazione essenziale, contenuto prima della navigazione, bersagli touch ≥ 24×24 px (meglio 44×44), font leggermente più grande (le slide di web design consigliano di **ingrandire** il testo sugli schermi molto piccoli).
- Il contenuto deve essere usabile a **320px di larghezza senza scroll orizzontale** e con **zoom al 200%** (WCAG 1.4.10, 1.4.4).
- Tabelle responsive: su schermi piccoli `display: block` su `tr`/`td`, nascondere `thead` in modo accessibile, mostrare l'intestazione con `td::before { content: attr(data-title); }`.

## Link, focus e stati

- Link riconoscibili **senza affidarsi solo al colore** (sottolineati nel testo; nei menu, forma/posizione evidenti).
- Distinguere i link visitati (`:visited`) da quelli non visitati **ovunque, anche nel menu di navigazione** (segnalato dalla prof in revisione 2025-26, vedi `docs/errori-noti.md`). Riportare in relazione i contrasti tra testo, link, link visitato e sfondo.
- Anche i **pulsanti** hanno stati `:hover`, `:focus` e `:active` ben riconoscibili.
- Ordine delle pseudoclassi: `:link`, `:visited`, `:focus`, `:hover`, `:active`.
- **Mai** `outline: none` senza un'alternativa altrettanto visibile. Stile `:focus` (o `:focus-visible`) ben evidente, con contrasto ≥ 3:1.
- Hover e focus devono cambiare qualcosa oltre al colore (bordo, sottolineatura, sfondo, icona).

## Testo nascosto ma accessibile

`display: none` e `visibility: hidden` nascondono il contenuto **anche agli screen reader**. Per testo destinato solo alle tecnologie assistive:

```css
.sr-only {
    position: absolute;
    width: 1px;
    height: 1px;
    overflow: hidden;
    clip: rect(1px, 1px, 1px, 1px);
    white-space: nowrap;
}

/* Skip link: hidden until focused (target: <main id="content" tabindex="-1">) */
.skip-link {
    position: absolute;
    left: -999em;
}
.skip-link:focus {
    left: 1rem;
    top: 1rem;
}
```

## Preferenze dell'utente

```css
@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation: none !important;
        transition: none !important;
        scroll-behavior: auto !important;
    }
}

@media (prefers-color-scheme: dark) {
    :root { /* ridefinire le variabili colore, verificando di nuovo i contrasti */ }
}
```

- Animazioni e transizioni minime, mai più di 3 lampeggiamenti al secondo.
- La dark mode è un plus opzionale: se la si fa, **tutti** i contrasti vanno riverificati.

## Stampa (`print.css`)

- `print.css` **riparte da zero**: `style.css` è collegato con `media="screen"`, quindi in stampa vale solo `print.css` e non c'è niente da sovrascrivere. **Niente `!important`** (errore segnalato dalla prof in revisione 2025-26).
- **Immagini ridotte**: quelle di contenuto con una larghezza contenuta (es. `max-width: 40%`), quelle decorative non si stampano. Immagini grandi occupano pagine e consumano inchiostro (altro rilievo della revisione 2025-26).
- Margini della pagina con `@page { margin: 2cm; }`.
- Nascondere menu, breadcrumb, form di ricerca, skip link, elementi interattivi inutili su carta (`display: none` qui va bene).
- Testo scuro su sfondo bianco, font serif in `pt` (es. 12pt), larghezza piena per il contenuto.
- Mostrare gli URL dei link esterni: `a[href^="http"]::after { content: " (" attr(href) ")"; }`.
- Evitare interruzioni di pagina dentro titoli, immagini e tabelle (`break-inside: avoid`, `break-after: avoid` sui titoli).

## Immagini nel CSS

- Le immagini **puramente decorative** vanno come `background-image`, non nell'HTML.
- Testo sopra un'immagine: garantire comunque il contrasto (overlay semitrasparente, `background-color` di fallback) e verificarlo con gli strumenti in `docs/risorse.md`.
- Preferire effetti CSS3 (gradienti, `border-radius`, ombre) alle immagini: più leggeri.
- Non usare "image replacement" per testo importante se non strettamente necessario; se usato, il testo deve restare accessibile e visibile a immagini disattivate.

## Specificità e `!important`

- Specificità = (n° id, n° classi/attributi/pseudoclassi, n° tag). A parità vince l'ultima regola.
- Mantenere selettori semplici e poco annidati; **evitare `!important`** (unica eccezione accettata: la regola `prefers-reduced-motion`).
