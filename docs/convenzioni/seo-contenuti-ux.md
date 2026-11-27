# SEO, contenuti e progettazione dell'esperienza

Fonte principale: slide "SEO", "Progettazione dei siti web", "Principi di Web Design".
Il regolamento chiede in relazione: **analisi degli utenti**, **ricerche sui motori di ricerca** a cui il sito deve rispondere, **azioni per migliorare il ranking**. Raccogliere le scelte man mano in `docs/relazione.md`.

## 1. Analisi dei requisiti (prima di tutto)

- Individuare le **categorie di utenti** (gruppi omogenei) e, per ognuna, gli **obiettivi**: cosa cercano, cosa vogliono fare, con quale dispositivo, con quale competenza.
- Per ogni classe di utenza: informazioni e funzionalità necessarie.
- L'audience è **locale o globale**? (lingua, formati di data/valuta, convenzioni culturali).
- Evitare stereotipi nella definizione degli utenti (esempi negativi nelle slide: "Bic for her", "Dodge La Femme").
- L'analisi dei requisiti serve anche alla fine, per **valutare** il sito.

## 2. Architettura dell'informazione

- Organizzazione, etichettatura, navigazione e ricerca devono rendere i contenuti **facili da trovare** (requisito del regolamento).
- **Schemi organizzativi**: esatti (alfabetico, cronologico, geografico) quando l'utente sa cosa cerca; ambigui (per argomento, per compito, per tipo di utente, metaforici) per esplorare. Se possibile, combinarli mantenendoli separati nella pagina.
- **Struttura**: gerarchia come base, sequenze dove c'è un ordine, ipertesto come complemento (non per la navigazione primaria), faccette per molti dati con attributi diversi.
- **Ampiezza vs profondità**: menu principale ≤ ~10 voci, ≤ 4–5 livelli. Struttura il più **piatta** possibile: le pagine importanti a pochi click (aiuta utenti e crawler). Legge di Hick: conta più l'ordine sensato delle scelte che il loro numero.
- Etichette chiare e non ambigue; elementi diversi mai con lo stesso nome.

## 3. Ogni pagina risponde a tre domande

Schema a tre pannelli (K. Instone):
1. **Dove sono?** → `<title>`, logo/nome del sito, `h1`, breadcrumb, voce corrente del menu evidenziata (e non cliccabile).
2. **Dove posso andare?** → menu coerente in tutte le pagine, link con testo chiaro.
3. **Di cosa si tratta?** → contenuto principale subito visibile.

Domande secondarie utili: come sono arrivato qui? chi gestisce il sito? dove trovo altre informazioni?

- **Area sicura / above the fold**: logo, navigazione principale, eventuale ricerca e informazioni chiave visibili senza scroll.
- Coerenza interna assoluta; rispettare le **convenzioni esterne** del web (logo in alto a sinistra che porta alla home, link sottolineati, carrello/area utente in alto a destra...) salvo ottimi motivi.
- Feedback (conferme, messaggi di stato) e **feedforward** (cosa succederà: testo dei bottoni chiaro, formato e peso dei file nei link).

## 4. Errori di usabilità da evitare (slide)

1. Testi di menu, bottoni e widget poco chiari
2. Elementi diversi con la stessa etichetta
3. Aggiornamenti parziali della pagina non segnalati
4. Non dire in anticipo cosa serve per completare un'operazione
5. Elementi cliccabili non riconoscibili
6. Scroll infinito
7. Non chiarire chi fa cosa
8. Trascurare il focus dell'attenzione
9. Gestire male gli errori dell'utente
10. Nessuna gerarchia visiva

Anche: niente pagina "in costruzione", niente intro/animazioni lunghe, niente form con troppe voci troppo presto, indicare sempre un contatto.

## 5. Contenuti e testi

- Il contenuto è la base: il sito deve "avere qualcosa da dire e dirlo bene".
- Testi per il web: brevi, scansionabili, per punti, con titoli significativi; parole chiave all'inizio di titoli e paragrafi.
- Linguaggio inclusivo, chiaro, in forma attiva e personale; niente tecnicismi inutili; evitare "verbi nascosti" ("Valuta", non "Procedi alla valutazione").
- Correttore di bozze, soprattutto per le parti in lingua straniera.
- **Copyright**: usare solo testi e immagini propri o con licenza adeguata, citando le fonti (vedi stock di immagini in `docs/risorse.md`).
- Immagini inclusive, che non perpetuino stereotipi.
- Calcolare l'indice **Gulpease** dei testi principali.

## 6. SEO tecnica (fattori interni)

| Fattore | Cosa fare |
|---|---|
| `<title>` | **Unico per pagina**, ≤ 55–60 caratteri, parola chiave all'inizio, dal **particolare al generale** ("Calendario eventi - Nome sito"), accattivante ma non clickbait |
| `meta description` | Unica per pagina, ≤ 145 caratteri, con parole chiave e possibilmente una call to action |
| `meta keywords` | Presente (la prof la mostra negli esempi), con poche parole pertinenti alla pagina |
| Intestazioni | Un `h1` per pagina con la parola chiave, gerarchia corretta |
| Markup semantico | `strong`/`em`, liste, `nav`, tabelle solo per dati: aiuta crawler e agenti AI |
| `alt` delle immagini | Significativi (contano anche per la SEO) |
| Codice valido | HTML e CSS senza errori |
| Velocità | Immagini ottimizzate, un CSS e un JS, `loading="lazy"` sotto la piega, niente librerie pesanti |
| Link | Nessun link rotto; testo dell'ancora attinente alla destinazione; link interni tra pagine correlate |
| Struttura | Alberatura piatta e scansionabile dai crawler (menu in HTML, non generato da JS) |
| Contenuti | **Mai contenuti duplicati** tra pagine |
| URL | Nomi di file parlanti, in minuscolo, con trattini (`event-detail.php?id=3`) |
| `robots` | `noindex` sulle pagine riservate/di servizio (login, area personale, form di modifica) |

Opzionali utili (scelte nostre): `sitemap.xml`, `robots.txt`, `lang` corretto, favicon.

**Fattori esterni** (link in entrata, link popularity, social): da citare in relazione come strategia, anche se non realizzabili nel progetto.

> Non tentare di manipolare i motori di ricerca (keyword stuffing, testo nascosto): si rischia la penalizzazione.

## 7. Parole chiave e ricerche da intercettare

Da compilare quando il tema è deciso (poi copiare in `docs/relazione.md`):

| Classe di utenti | Esempio di ricerca su Google | Pagina che deve rispondere | Parole chiave |
|---|---|---|---|
| _[...]_ | _"..."_ | _[pagina]_ | _[...]_ |

## 8. Design emotivo (con misura)

- Coerenza, fiducia, personalità del sito adatta al pubblico; sorpresa, piacere, anticipazione, esclusività e ricompense si possono usare, **mai** a scapito di usabilità e accessibilità.
- Tono informale utile soprattutto nei messaggi di errore e nelle pagine 404.

## 9. Mobile first

- Partire dal dispositivo più piccolo: scegliere con attenzione **quali contenuti e funzionalità** servono davvero; aiuta a semplificare anche il desktop.
- Utente mobile = "un occhio e un pollice": contenuto prima della navigazione, navigazione ben posizionata, solo scelte rilevanti, bersagli grandi.
- Rendering veloce: pochi file, immagini leggere, CSS3 al posto di immagini dove possibile.
