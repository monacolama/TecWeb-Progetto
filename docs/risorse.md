# Risorse e strumenti

## Risorse consigliate dalla prof

### Accessibilità del testo
- Calcolatore per migliorare l'accessibilità di un testo (tipografia, interlinea, larghezza): https://grtcalculator.com/
- Comprensibilità di un testo:
  - **indice Gulpease** (testi in italiano): https://farfalla-project.org/readability_static/
  - testi in inglese: https://www.perrymarshall.com/grade/

### Immagini
- Stock di immagini inclusive:
  - https://affecttheverb.com/collection
  - https://nappy.co
  - https://www.gettyimages.it/immagine/gender-inclusion
- Stock di immagini: https://www.istockphoto.com/
- _Verificare sempre la licenza d'uso e citare le fonti in relazione._

### Font
- Articolo con lista di font accessibili: https://www.accessibilitychecking.com/blog/fonts-accessibility/
- Scelta del font accessibile (dalle slide): https://piccianeri.com/accessible-typeface/

### Colori
- Palette accessibili in Figma: https://www.figma.com/community/file/909176640411029401
- Tanaguru Contrast Finder: https://contrast-finder.tanaguru.com/
- Color Safe: http://colorsafe.co/
- Creare palette: https://coolors.co/
- Alternative al nero/bianco puro: https://uxplanet.org/alternatives-to-using-pure-black-000000-for-text-and-backgrounds-54ef0e733cdb

### Contrasto
- Optimal Overlay Finder (testo leggibile su immagine): https://codepen.io/yaphi1/pen/oNbEqGV
- Text on background image a11y check: https://www.brandwood.com/a11y/

## Strumenti citati nelle slide

### Validazione
- HTML5 (Nu Validator, necessario anche per ARIA): https://validator.w3.org/nu/
- CSS: https://jigsaw.w3.org/css-validator/
- Supporto delle funzionalità nei browser: https://caniuse.com/

### Accessibilità
- WAVE (WebAIM), anche estensione Chrome: https://wave.webaim.org/
- axe DevTools (estensione)
- Google Lighthouse (DevTools di Chrome)
- Total Validator: https://www.totalvalidator.com/ — raccomandato sempre dalla prof. Versione **Basic** (nei laboratori), non "Test". Per le pagine dietro login: estensione del browser → Opzioni → "Toolbar action" = **"Send DOM"**, con l'applicazione aperta.
- Strumenti di accessibilità dell'Università di Padova (dalle slide): https://web.math.unipd.it/accessibility/
- ARC Toolkit (TPGi), estensione Chrome
- Silktide (estensione Chrome: simula disabilità, mostra la struttura dei titoli)
- Web Developer Toolbar (disattivare CSS/JS/immagini)
- Strumenti per sviluppatori di Firefox e Safari (pannello Accessibilità)
- Chrome Device Emulation (dispositivi e viewport)
- Albero decisionale per gli `alt`: https://www.w3.org/WAI/tutorials/images/decision-tree/
- Valori di `autocomplete`: https://www.w3schools.com/tags/att_input_autocomplete.asp
- Numeri accessibili: https://accessiblenumbers.com/

### Colori e daltonismo
- Color Oracle (simulatore daltonismo): https://colororacle.org/
- Colour Contrast Analyser (CCA, TPGi)
- Contrasto tra 3 colori (testo, link, sfondo): https://toolness.github.io/accessible-color-matrix/
- https://color.review/
- https://www.thecolorcontrastchecker.com/
- https://www.toptal.com/designers/colorfilter
- https://color.a11y.com/

### Screen reader (per i test manuali)
- NVDA (Windows, gratuito), VoiceOver (macOS/iOS, integrato), TalkBack (Android)

## Sito di riferimento

- https://www.bonaegava.com/ — indicato dalla prof come esempio di sito "da 30": accessibile e ben fatto, con una grafica curata ma sobria.

## Concorso "Accattivante Accessibile" (facoltativo)

Concorso del dipartimento a cui si può partecipare con il sito del progetto: https://web.math.unipd.it/CAA/
- Edizione 2026: iscrizione su un Moodle apposito dopo la consegna di febbraio, consegna sul server `caa.studenti.math.unipd.it` (nel tunnel SSH `caa` al posto di `tecweb`), documento sui test di accessibilità di **massimo 5 pagine**.
- Requisiti 2026: WCAG 2.1 AA, home più almeno 7 pagine foglia, almeno 7 immagini (escluse icone e loghi), niente _lorem ipsum_ né contenuti copiati, linguaggio inclusivo.
- _Date e requisiti dell'edizione 2027 da verificare quando escono._

## Riferimenti normativi e specifiche
- WCAG 2.2: https://www.w3.org/TR/WCAG22/
- Quick reference WCAG: https://www.w3.org/WAI/WCAG21/quickref/
- WAI-ARIA 1.1: https://www.w3.org/TR/wai-aria-1.1/
- Guida ARIA per sviluppatori: https://www.w3.org/WAI/ARIA/apg/
- Basi di WAI-ARIA (MDN, in italiano): https://developer.mozilla.org/it/docs/Learn/Accessibilit%C3%A0/WAI-ARIA_basics
- Guida di stile accessibile: https://a11y-style-guide.com/style-guide/
- Specifiche HTML/CSS W3C, documentazione PHP: https://www.php.net/docs.php

## Bibliografia del corso (per citazioni in relazione)
- Rachel Andrew, *The New CSS Layout*, A Book Apart, 2017 (codice: https://github.com/abookapart/new-css-layout-code)
- Laura Kalbag, *Accessibility for Everyone*, A Book Apart, 2017
- Geri Coady, *Color Accessibility Workflows*, A Book Apart, 2017
- Aaron Gustafson, *Web Design Adattivo*, Pearson, 2017
- Luke Wroblewski, *Mobile First*, A Book Apart, 2011
- Ethan Marcotte, *Responsive Web Design*, A Book Apart, 2014
- Aarron Walter, *Designing for Emotion*, A Book Apart, 2011
- Pasqualini, Giomi, *Web Usability*, Hoepli, 2014
- Enrico Zimuel, *Sviluppare in PHP 7*, Tecniche Nuove, 2019

## Materiale del corso
Le slide originali (PDF e versioni .md) sono nella cartella `Slides` del corso: introduzione, progettazione, principi di web design, HTML, CSS, accessibilità, SEO, JavaScript, PHP, più le checklist di accessibilità (AccessiCart, Hardgroup WCAG 2.1).
