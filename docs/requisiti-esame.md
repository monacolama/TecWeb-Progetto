# Requisiti d'esame — Regolamento ufficiale del progetto

> Trascrizione fedele del regolamento fornito dalla docente. **Non modificare** senza aver ricevuto un nuovo regolamento.
> Le note in corsivo alla fine di ogni sezione sono interpretazioni del gruppo, non parte del regolamento.

## Regole generali

- Il progetto deve essere realizzato da **gruppi di 4 persone**.
- La consegna nella sessione di **Febbraio** (e solo per quella) prevede **due punti bonus**, sommati al voto del progetto **solo se** è valutato nel complesso sufficiente (≥ 18).
- Il voto del progetto resta valido per l'intero anno accademico, ovvero **fino al 30 settembre 2027**. Lo scritto deve essere superato entro la stessa data.
- Se il progetto è insufficiente o il voto non è soddisfacente, va **rifatto per intero, da zero, senza riutilizzare codice** del progetto già consegnato.
- In caso di **sospetta copiatura**, i docenti convocano gli studenti per un **orale**. In caso di diniego il progetto è automaticamente insufficiente.
- I docenti possono richiedere, a propria discrezione, **orali integrativi** al gruppo e/o ai singoli.

## Specifiche tecniche

1. Il sito web deve essere realizzato con lo standard **HTML5**. Le pagine devono **degradare in modo elegante** e devono **rispettare la sintassi XML**.
2. Il layout deve essere realizzato con **CSS puri** (CSS2 o CSS3).
3. L'uso dei layout **Flex e Grid**, se sviluppati in maniera corretta ed utilizzati ragionevolmente, viene valutato **molto positivamente**.
4. Il sito deve rispettare la **completa separazione tra contenuto, presentazione e comportamento**.
5. Il sito deve essere **accessibile a tutte le categorie di utenti**.
6. Il sito deve organizzare i propri contenuti in modo da poter essere **facilmente reperiti** da qualsiasi utente.
7. Il sito deve contenere pagine che utilizzino **script PHP per collezionare e pubblicare dati inseriti dagli utenti** (deve essere sviluppata anche la possibilità di **modifica e cancellazione** dei dati stessi).
8. Tra gli input richiesti all'utente deve esserci **almeno un campo di testo libero**.
9. Deve essere presente una forma di **controllo dell'input** inserito dall'utente, **sia lato client che lato server**.
10. I dati inseriti dagli utenti devono essere salvati in un **database**.
11. È preferibile che il database sia **in forma normale**.

Il progetto deve essere accompagnato da una **relazione** che illustri le fasi di **progettazione, realizzazione e test** ed evidenzi il **ruolo svolto dai singoli componenti** del gruppo.

È richiesta un'**analisi iniziale delle caratteristiche degli utenti** che il sito si propone di raggiungere e delle **possibili ricerche sui motori di ricerca** a cui il sito deve rispondere. Inoltre si devono indicare le **azioni intraprese per migliorare il ranking** del sito.

Le pagine web devono essere accessibili **indipendentemente dal browser e dalle dimensioni dello schermo**. Considerazioni riguardanti diversi dispositivi (laddove possibile) verranno valutate positivamente.

> **Il non rispetto di anche una sola di queste specifiche comporta la non sufficienza del progetto.**

## Regole per la consegna

Il non rispetto di anche una sola di queste regole può comportare l'esclusione dalla consegna o una penalizzazione:

- La relazione deve contenere **in prima pagina**:
  - l'utente amministratore, se presente, con login e password uguali ad **`admin`**;
  - l'utente semplice, se presente, con login e password uguali ad **`user`**;
  - **indirizzo web** del sito;
  - eventuali password degli utenti da usare in fase di correzione (una coppia login-password per ogni classe di utenza);
  - **indirizzo email del referente** del gruppo.
- I file PHP devono avere i **permessi corretti**.
- Il sito deve utilizzare **link relativi**, per poter essere installato su server o cartelle diversi. Eventuali operazioni particolari di installazione vanno indicate in relazione.
- Il progetto va consegnato **in due modi**:
  1. installato sulla macchina **`tecweb.studenti.math.unipd.it`**, nella home di uno dei componenti (quella login verrà **bloccata** per il tempo della correzione, in genere almeno due settimane);
  2. tramite il **form di consegna su Moodle**: il referente carica un **file zip** con tutto il codice sorgente (i file presenti sull'account tecweb), un **dump del database** e la **relazione**.
- Il file va caricato **entro la scadenza**, pena l'esclusione dalla correzione (si riconsegna alla sessione successiva).

---

_Note del gruppo:_
- _"Sintassi XML" = ogni pagina, così come arriva al browser, deve essere XML ben formato (anche l'output generato dal PHP)._
- _"Degradare in modo elegante" = il sito resta usabile senza CSS, senza immagini, su browser diversi, vecchi o testuali._
- _JavaScript disattivato: dal 2022 la prof ha precisato che il funzionamento con JS disattivato non è più richiesto, purché il JS non generi i contenuti. Per scelta nostra contenuti e CRUD funzionano comunque anche senza JS (vedi `docs/errori-noti.md`, sezione B)._
- _Poiché la login di consegna viene bloccata, scegliere come host un componente che non abbia bisogno del proprio account tecweb durante la correzione._
- _Il blocco dell'account scatta automaticamente alla scadenza: il sito deve essere già installato e decompresso in `public_html` prima di quel momento._
