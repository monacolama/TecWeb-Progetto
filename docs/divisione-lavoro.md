# Divisione del lavoro

Chi fa cosa, cosa decidere prima di iniziare e in che ordine lavorare.
È una **proposta**: si modifica insieme nella fase 0, poi vale per tutti. I termini tecnici sono spiegati nel [glossario](#glossario) in fondo.

## Il sito in breve

Una pasticceria specializzata in cinnamon roll di vari gusti, con spedizione.

- Il **cliente** (`user`) riempie il carrello, ordina e scrive recensioni.
- L'**amministratore** (`admin`) gestisce prodotti, ordini, recensioni e messaggi.
- L'ordine è **simulato**, con pagamento alla consegna: il sito non chiede mai dati di carta.

| Il regolamento chiede | Come lo copriamo |
|---|---|
| Dati inseriti, modificati e cancellati dagli utenti | Ordini (modificabili o annullabili finché non sono in preparazione) e recensioni |
| Almeno un campo di testo libero | Testo della recensione, note di consegna, messaggio dalla pagina Contatti |
| Contenuti facili da trovare | Elenco dei prodotti con ricerca e filtri per categoria e allergeni |
| Dati in un database, meglio se in forma normale | [Bozza del database](#bozza-del-database) |

---

## Chi fa cosa

Ognuno realizza le proprie pagine **per intero**: HTML, CSS, JavaScript, PHP e query. In più segue un aspetto per tutto il sito. Così ognuno ha lavorato con tutte le tecnologie e sa spiegarle a un eventuale orale.

| | Componente | Pagine da realizzare | Cosa segue per tutto il sito |
|---|---|---|---|
| **A – Vetrina** | _[nome]_ | Home, I nostri roll (ricerca e filtri), scheda del prodotto con le recensioni, Il laboratorio, Contatti (il messaggio si salva nel database) | Grafica e CSS (`style.css`, `print.css`, colori), SEO |
| **B – Carrello e ordini** | _[nome]_ | Carrello, spedizione e conferma, i miei ordini, modifica e annullamento di un ordine | JavaScript e controllo dei form, revisione finale della relazione |
| **C – Account e recensioni** | _[nome]_ | Registrazione, login e logout, profilo, scrittura, modifica ed eliminazione di una recensione | Database, sicurezza, pubblicazione su tecweb |
| **D – Amministrazione** | _[nome]_ | Pannello, prodotti (inserimento, modifica, eliminazione), stato degli ordini, controllo di recensioni e messaggi | Accessibilità, qualità dell'HTML, test |

**"Seguire un aspetto"** non significa farlo da soli. A, per esempio, prepara il CSS comune e aiuta gli altri a usarlo, ma ognuno scrive il CSS delle proprie pagine.

**Perché è equa**
- Tutti hanno 4–5 pagine, almeno un form con i dati controllati sia nel browser (JavaScript) sia sul server (PHP), una query che legge dal database e una che ci scrive.
- Tutti scrivono circa 3,5 pagine di relazione, più mezza pagina su di sé.
- A ha i form più semplici, ma cura il CSS comune e la SEO. B ha la logica più complessa, ma nessun incarico su server o test.

Se durante il lavoro una parte si rivela più pesante, si sposta qualche pagina e si aggiorna questa tabella.

### Incarichi singoli

| Incarico | Cosa comporta | Chi |
|---|---|---|
| **Referente** | La sua email va in prima pagina della relazione; carica lo zip su Moodle | _[nome]_ |
| **Account tecweb** | Il sito sta nella sua home sul server. L'account resta bloccato durante la correzione, in genere almeno due settimane. Meglio C, se può farne a meno | _[nome]_ |

### Regole comuni

- **Nessuno prova solo le proprie pagine**: A prova quelle di B, B quelle di C, C quelle di D, D quelle di A. Lo stesso giro vale per approvare le pull request.
- `style.css` e `script.js` sono file unici: ognuno aggiunge il proprio codice in una sezione con un commento, senza toccare quelle degli altri. Le modifiche alla parte comune si concordano con A (CSS) o B (JavaScript).
- Si riusa ciò che c'è già: `buildPage()` e `MENU_ITEMS` in `php/page.php`, `e()` e `loadTemplate()` in `php/utils.php`, `getConnection()` in `php/db.php`.
- Il lavoro già fatto (struttura iniziale, controlli automatici, documentazione) va nella scheda personale di chi l'ha svolto.

---

## Fase 0: decisioni da prendere insieme

Sono in quest'ordine perché ognuna serve alla successiva. **Il lavoro separato inizia solo quando sono tutte spuntate.**

- [ ] **1. Nome, spedizione e gusti.** Come si chiama il sito, dove spediamo (una città o tutta Italia), con quali gusti partiamo. Testi e immagini devono essere nostri o avere una licenza adatta.
  _Dove si scrive:_ `docs/regole-progetto.md`, README, sezione 1 della relazione.
- [ ] **2. Utenti.** A chi si rivolge il sito: 2–4 gruppi di persone. Per ognuno: cosa vuole fare, con quale dispositivo, quali difficoltà può avere, cosa cercherebbe su Google. Il regolamento chiede questa analisi.
  _Dove si scrive:_ [sezione 2 della relazione](relazione/02-analisi-requisiti.md), che contiene già una proposta.
- [ ] **3. Mappa del sito.** Tutte le pagine e come si passa dall'una all'altra: quali stanno nel menu, quali richiedono il login, quali sono solo per l'amministratore. Si decidono anche i nomi dei file (in inglese), così i link tra le pagine di persone diverse funzionano.
  _Proposta per il menu:_ Home, I nostri roll, Il laboratorio, Contatti, Carrello, Accedi (Area personale dopo il login).
  _Dove si scrive:_ [sezione 3.1 della relazione](relazione/03-progettazione.md).
- [ ] **4. Database.** Quali dati salviamo e in quali tabelle, partendo dalla bozza qui sotto. C la traduce poi in SQL.
  _Dove si scrive:_ `db/schema.sql` e [sezione 3.3 della relazione](relazione/03-progettazione.md).
- [ ] **5. Aspetto delle pagine.** Uno schizzo, anche a mano, di home, elenco dei prodotti e un form: prima per telefono, poi per computer. Più una prima idea di colori.
  _Dove si scrive:_ foto degli schizzi in `docs/relazione/img/`.
- [ ] **6. Persone.** Chi prende A, B, C e D, chi fa il referente, quale account tecweb si usa. Se due persone vogliono la stessa parte, la prende chi conosce meno l'argomento.
  _Dove si scrive:_ tabelle qui sopra.
- [ ] **7. Date.** La consegna è il **4 febbraio 2027**. Quel giorno il sito deve essere **già installato** su tecweb, perché l'account si blocca. Restano da controllare l'ora esatta su Moodle e da confermare le date delle fasi, tenendo conto degli esami di ognuno.
  _Dove si scrive:_ tabella delle fasi qui sotto.

---

## Fasi

Le date sono una proposta, calcolata all'indietro dalla consegna del **4 febbraio 2027**. Puntiamo a finire due giorni prima, per avere margine se qualcosa non funziona su tecweb o su Moodle.

| Fase | Cosa si fa | È finita quando | Entro |
|---|---|---|---|
| **0. Insieme** | Le sette decisioni qui sopra | Tutti e quattro le approvano | lunedì 4 gennaio |
| **1. Basi comuni** | **A** layout e CSS comune; **B** funzioni JavaScript per controllare i form; **C** tabelle, login e controllo degli accessi; **D** un form accessibile che gli altri useranno come esempio, più l'elenco dei test | Tutto è unito in `main` | lunedì 11 gennaio |
| **2. Pagine** | Ognuno le proprie, con gli appunti per la relazione nella stessa pull request. Intanto C fa una prima prova di pubblicazione su tecweb | Si può inserire, modificare e cancellare tutto il previsto e i controlli automatici sono verdi | lunedì 25 gennaio |
| **3. Test incrociati** | Tastiera, screen reader, schermo da 320px, stampa, Total Validator. Ognuno scrive le proprie sezioni della relazione | I problemi trovati sono corretti e annotati nella [sezione 7 della relazione](relazione/07-test.md) e le sezioni della relazione sono scritte | domenica 31 gennaio |
| **4. Consegna** | Il codice non si modifica più. Relazione riletta, PDF, sito su tecweb, zip su Moodle | [`checklist-consegna.md`](checklist-consegna.md) è tutta spuntata | martedì 2 febbraio |

---

## Bozza del database

Da confermare nella fase 0. I nomi sono in inglese e al singolare, come da convenzione.

| Tabella | Cosa contiene | Collegata a |
|---|---|---|
| `user` | Clienti e amministratore. Esiste già: vanno aggiunti nome ed email | – |
| `category` | Categorie dei prodotti (es. classici, speciali, box) | – |
| `product` | Nome, descrizione, prezzo, immagine, disponibile o no | `category` |
| `allergen` | Elenco degli allergeni | – |
| `product_allergen` | Quali allergeni contiene ogni prodotto | `product`, `allergen` |
| `customer_order` | Destinatario, indirizzo, data di consegna, note, stato | `user` |
| `order_item` | I prodotti di un ordine, con quantità e prezzo | `customer_order`, `product` |
| `review` | Voto e testo, una per ogni coppia cliente–prodotto | `user`, `product` |
| `message` | Messaggi inviati dalla pagina Contatti | – |

Scelte da saper spiegare:
- **`product_allergen`** serve perché un roll può avere più allergeni e lo stesso allergene può stare in più roll.
- **Il prezzo in `order_item` non è una ripetizione**: registra quanto è stato pagato, anche se il listino cambia dopo.
- **`customer_order` e non `order`**: `order` è una parola riservata di SQL.
- **Un prodotto già ordinato non si cancella**, si segna come non disponibile: altrimenti gli ordini passati perderebbero i dati.
- **Il carrello non è nel database**: sta nella sessione PHP finché l'ordine non viene confermato.

Stati di un ordine: ricevuto → in preparazione → spedito → consegnato, oppure annullato. Il cliente può modificarlo o annullarlo solo finché è "ricevuto".

---

## Glossario

| Termine | Significato |
|---|---|
| **Branch** | Una copia di lavoro del progetto in cui si modifica senza toccare la versione comune (`main`) |
| **Pull request** | La richiesta, su GitHub, di unire il proprio branch a `main`. Un altro componente la controlla e la approva |
| **Controlli automatici** | I test che GitHub esegue da solo a ogni invio di codice. Verde = tutto a posto (vedi README) |
| **Query** | Un'istruzione SQL che legge o scrive dati nel database |
| **Forma normale** | Un database organizzato in modo che ogni dato stia in un posto solo. Es. il nome di una categoria è scritto solo in `category` |
| **Sessione** | Il modo in cui il PHP si ricorda di un visitatore da una pagina all'altra (login, carrello) |
| **SEO** | Ciò che si fa perché il sito si trovi facilmente sui motori di ricerca |
| **Breadcrumb** | Il percorso in cima alla pagina: "Ti trovi in: Home >> I nostri roll" |
| **Screen reader** | Il programma che legge ad alta voce lo schermo a chi non vede |
| **WCAG** | Le linee guida internazionali sull'accessibilità dei siti. Noi puntiamo al livello AA |
| **Falso positivo** | Un errore segnalato da uno strumento che in realtà non è un errore |
