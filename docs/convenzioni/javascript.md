# Convenzioni JavaScript

Fonte principale: slide "JavaScript" (scripting non intrusivo, progressive enhancement), "Accessibilità".

## Principi

- **Scripting non intrusivo**: il JS migliora una pagina che è già semantica, accessibile e funzionante.
- **JS disattivato**: dal 2022 la prof ha precisato che il funzionamento con JS disattivato **non è più richiesto**, purché il JS **non generi i contenuti** (problema di SEO e accessibilità). Va comunque provato su browser diversi, senza sintassi troppo recenti.
- **Scelta nostra (progressive enhancement leggero)**: contenuti e CRUD passano da HTML + PHP (form inviati al server, link veri), quindi funzionano anche senza JS; per menu e miglioramenti di interfaccia il fallback senza JS è facoltativo.
- In relazione **non** scrivere "il sito è accessibile perché funziona con JS disattivato" (indicazione della prof).
- **Separazione struttura/comportamento**: un solo file esterno `js/script.js`, caricato con `defer="defer"`. **Niente** `onclick`, `onload`, `onsubmit`... nell'HTML e niente `<script>` inline.
- **JavaScript vanilla**, nessuna libreria (jQuery compreso) salvo decisione esplicita del gruppo. Niente risorse da CDN esterni.
- Niente `document.write`, `alert`, `confirm`, `prompt` per comunicare con l'utente: i messaggi vanno nel DOM, in modo accessibile.
- Niente "browser sniffing" (`navigator.userAgent`): testare le **funzionalità** (`if ('querySelector' in document && 'addEventListener' in window)`).

## Stile del codice

- `const` e `let`, mai `var` né variabili globali implicite. Racchiudere il codice in funzioni.
- Nomi in inglese, `camelCase` per variabili/funzioni.
- Punto e virgola sempre.
- Commenti brevi in inglese dove serve spiegare il perché.
- **Programmare sulla difensiva**: JS non è tollerante agli errori, uno solo blocca tutto lo script. Controllare che un elemento esista prima di usarlo:

```js
function initForm() {
    const form = document.getElementById("event-form");
    if (!form) {
        return; // this page has no form
    }
    form.addEventListener("submit", validateEventForm);
}

document.addEventListener("DOMContentLoaded", function () {
    initForm();
    initMenu();
});
```

- Usare la **event delegation** quando molti elementi condividono lo stesso comportamento (handler sul contenitore + controllo su `event.target`).
- Preferire `textContent` a `innerHTML` (evita di iniettare HTML, e quindi XSS). Usare `innerHTML` solo con contenuto costruito da noi.
- Per cambiare l'aspetto, aggiungere/rimuovere **classi** (`classList.add/remove/toggle`). **Mai `element.style`**: la prof lo ha segnalato in revisione 2025-26 come "errore fatto da tutti" (vedi `docs/errori-noti.md`).
- Eventi di puntatore (`pointerdown`, ecc.) o `click` invece di eventi solo-mouse (`mouseover`) per azioni importanti: devono funzionare anche con tastiera e touch.

## Validazione lato client (obbligatoria)

Il regolamento chiede controlli **sia lato client sia lato server**. Il controllo client serve per l'usabilità (feedback immediato), **non** per la sicurezza: il PHP rifà sempre tutti i controlli.

Linee guida:
- Prima livello: attributi HTML5 (`required`, `type`, `maxlength`, `min`, `max`, `pattern`).
- Secondo livello: JS su `submit` (e opzionalmente su `blur`/`change` del singolo campo) con le **stesse regole** del server (stesse regex, stesse lunghezze massime). Tenere le regole in un unico oggetto per non duplicarle in giro.
- Se c'è un errore: `event.preventDefault()`, messaggio testuale vicino al campo, `aria-invalid="true"` sul campo, messaggio collegato con `aria-describedby`, focus sul **primo** campo errato.
- L'invio va bloccato **già al primo tentativo**: in un progetto 2025-26 il form partiva al secondo submit (lo fermava solo il PHP) ed è stato segnalato. Provarlo sempre: form vuoto → invio → nessuna richiesta al server.
- Il focus va sul primo errore, ma **non** va trattenuto lì finché l'utente non corregge (sarebbe una trappola da tastiera, WCAG 2.1.2).
- Controlli tipici che non devono sfuggire: campo fatto di **soli spazi** (usare `trim()`), campo obbligatorio vuoto, cifre in un campo nome. `required` e `type="email"` da soli non bastano.
- Messaggi specifici e con suggerimento ("Inserisci una email valida, ad esempio nome@dominio.it"), non generici.
- Quando l'errore è corretto, rimuovere messaggio e `aria-invalid`.

Esempio di struttura:

```html
<label for="title">Titolo <span class="required">(obbligatorio)</span></label>
<input type="text" id="title" name="title" maxlength="100" required="required"
       aria-describedby="title-error" />
<p id="title-error" class="error-message" role="alert"></p>
```

```js
const rules = {
    title: {
        test: function (value) { return value.trim().length >= 3 && value.length <= 100; },
        message: "Il titolo deve avere tra 3 e 100 caratteri."
    }
};

function validateField(input) {
    const rule = rules[input.name];
    const errorBox = document.getElementById(input.id + "-error");
    if (!rule || !errorBox) {
        return true;
    }
    const valid = rule.test(input.value);
    errorBox.textContent = valid ? "" : rule.message;
    if (valid) {
        input.removeAttribute("aria-invalid");
    } else {
        input.setAttribute("aria-invalid", "true");
    }
    return valid;
}

function validateEventForm(event) {
    const inputs = event.currentTarget.querySelectorAll("input, textarea, select");
    let firstInvalid = null;
    inputs.forEach(function (input) {
        if (!validateField(input) && !firstInvalid) {
            firstInvalid = input;
        }
    });
    if (firstInvalid) {
        event.preventDefault();
        firstInvalid.focus();
    }
}
```

> Gli attributi `data-*` possono contenere i messaggi di errore nell'HTML (es. `data-msg-required="..."`), letti con `element.dataset.msgRequired`: aumenta il disaccoppiamento.

## Conferma delle cancellazioni

Scelta nostra: la cancellazione passa da una **pagina PHP di conferma** (o da un form `post` con conferma), così funziona anche senza JS. Il JS può solo migliorare l'esperienza (es. mostrare la conferma nella stessa pagina), mai essere l'unico meccanismo.

## Cose da evitare

- Contenuti o operazioni CRUD raggiungibili solo con JS (contenuti caricati solo via AJAX, link `href="#"` o `javascript:`). Un menu a scomparsa gestito dal JS è accettabile, purché resti utilizzabile da tastiera.
- Elementi interattivi creati con `div`/`span` + JS: usare `button`, `a`, `input`.
- Animazioni JS che ignorano `prefers-reduced-motion`.
- `localStorage`/cookie per dati importanti: si possono cancellare; i dati veri stanno nel DB.
- Uso di AJAX (`fetch`) senza fallback: se usato, il form deve comunque funzionare con un normale invio.
