# Come scriviamo la relazione

Consegniamo **una sola relazione per gruppo**: il regolamento chiede "una relazione che illustri le fasi di progettazione, realizzazione e test ed evidenzi il ruolo svolto dai singoli componenti". Ognuno scrive le sezioni sulla parte che ha seguito, più una scheda su di sé.

Il testo sta nella cartella [`docs/relazione/`](relazione/), un file per sezione. Questa pagina spiega come scriverlo. Chi è A, B, C o D si vede in [`divisione-lavoro.md`](divisione-lavoro.md).

## Come si procede

1. **Mentre lavori**, ogni volta che fai una scelta scrivi due righe sotto "Appunti" nel file della tua sezione. A fine progetto non te le ricorderai.
2. **Quando le tue pagine sono finite**, trasforma gli appunti in testo.
3. **Fai rileggere** la sezione a un altro componente: deve capirla senza chiederti spiegazioni e deve corrispondere al codice.
4. **Alla fine** B uniforma stile e termini di tutto il testo e si genera il PDF.

Appunti e testo seguono lo stesso percorso del codice: branch e pull request. Gli appunti su una pagina vanno nella stessa pull request della pagina.

## Chi scrive cosa

| Sezione | Chi | Pagine |
|---|---|---|
| [Copertina](relazione/copertina.example.md) | Referente | 1 |
| [1. Introduzione](relazione/01-introduzione.md) | B | 0,5 |
| [2. Analisi dei requisiti](relazione/02-analisi-requisiti.md): 2.1 Utenti | C | 0,5 |
| 2.2 Ricerche sui motori di ricerca | B | 0,5 |
| 2.3 Funzionalità | C | 0,5 |
| [3. Progettazione](relazione/03-progettazione.md): 3.1 Architettura dell'informazione | B | 1 |
| 3.2 Layout e scelte grafiche | A | 1,5 |
| 3.3 Database | C | 1 |
| [4. Realizzazione](relazione/04-realizzazione.md): 4.1 HTML | D | 0,5 |
| 4.2 CSS | A | 1 |
| 4.3 JavaScript | B | 1 |
| 4.4 PHP | C | 1 |
| [5. Accessibilità](relazione/05-accessibilita.md) | D | 1,5 |
| [6. SEO](relazione/06-seo.md) | A | 1 |
| [7. Test](relazione/07-test.md) | D (tutti aggiungono i propri test) | 1,5 |
| [8. Installazione](relazione/08-installazione.md) | C | 0,5 |
| [9. Organizzazione del lavoro](relazione/09-organizzazione.md) | Tutti: mezza pagina a testa | 2 |
| [10. Conclusioni](relazione/10-conclusioni.md) | B | 0,5 |

Totale: circa 17 pagine, 4 a testa più la copertina. Le lunghezze sono una scelta nostra, non una richiesta della prof: le relazioni dei progetti valutati 30 negli ultimi anni ne hanno tra 11 e 17. Conta che ogni scelta sia motivata.

## Come si racconta una scelta

Rispondi a quattro domande:

1. **Cosa** abbiamo scelto?
2. **Perché?**
3. Cosa abbiamo **scartato**, e per quale motivo?
4. Come abbiamo **controllato** che funzioni?

Esempio (inventato, serve a mostrare la forma):

> Salviamo il prezzo di ogni roll anche nell'ordine. Se il listino cambia, gli ordini già fatti devono mostrare quanto il cliente ha pagato. Abbiamo scartato l'idea di leggere sempre il prezzo dal prodotto, perché avrebbe modificato gli ordini passati. Per verificarlo abbiamo cambiato il prezzo di un roll e ricontrollato un ordine precedente.

Non serve per ogni dettaglio: bastano le 3–4 scelte più importanti di ogni sezione.

## Come si scrive

- **Usa il "noi" e frasi brevi**: "abbiamo scelto", non "è stato scelto".
- **Passato** per il lavoro svolto ("abbiamo provato"), **presente** per come funziona il sito ("il form mostra l'errore").
- **Spiega le sigle** la prima volta che compaiono. Nomi di file e codice in `monospace`.
- **Criteri di accessibilità** sempre in questa forma: "WCAG 2.1, criterio 1.4.3 (AA)".
- **Figure e tabelle** numerate, con didascalia, e citate nel testo ("vedi Figura 2"). Le immagini vanno in `docs/relazione/img/`.
- **Codice**: poche righe e solo se servono a spiegare. Il resto è nello zip.
- **Fonti**: cita testi, immagini e materiali non nostri, con la licenza.

| Invece di | Scrivi |
|---|---|
| "Il sito è accessibile." | "Tutti i form si compilano solo con la tastiera: li abbiamo provati uno per uno (Tabella 4)." |
| "Abbiamo usato colori adatti." | "Il testo ha un contrasto di _[valore]_ con lo sfondo; il minimo è 4,5:1 (WCAG 2.1, criterio 1.4.3, AA)." |
| "Sono stati fatti vari test." | "Abbiamo provato le 5 pagine pubbliche con _[strumento]_ il _[data]_: 2 errori, entrambi corretti." |

## Cosa non scrivere

- **Test non fatti** o risultati a memoria: ogni test ha data, strumento, pagina, esito e correzione.
- **"Il sito è accessibile perché funziona con JavaScript disattivato"**: la prof ha chiesto di non scriverlo ([`errori-noti.md`](errori-noti.md), sezione B).
- **`meta keywords` come azione principale per la SEO**: i motori di ricerca principali lo ignorano.
- **Problemi nascosti**: limiti rimasti e falsi positivi si dichiarano. Meglio dirlo noi che farlo trovare in correzione.

## Quando una sezione è finita

- [ ] Risponde a tutte le domande nel riquadro "GUIDA"
- [ ] Il riquadro "GUIDA", gli "Appunti" e i segnaposto `_[...]_` sono stati tolti
- [ ] Le scelte importanti hanno motivo e verifica
- [ ] Ciò che descrive corrisponde al codice in `main`
- [ ] Un altro componente l'ha riletta

Per trovare ciò che manca ancora:

```bash
grep -rnE 'GUIDA|\[\.\.\.\]|_\[|Appunti|da confermare' docs/relazione/
```

## Prima pagina e PDF

Il regolamento impone cosa scrivere in **prima pagina**: se manca qualcosa si rischia l'esclusione. Si parte da [`copertina.example.md`](relazione/copertina.example.md), si copia in `docs/relazione/copertina.md` e si compila. La copia **non va in git**, perché contiene matricole ed email e la repository è pubblica (è già nel `.gitignore`).

Nel PDF la copertina deve essere **la prima pagina**, prima dell'indice. B prova a generare il PDF già nella fase 2, con le prime sezioni, per non scoprire problemi alla consegna. Lo strumento è da scegliere: una possibilità è `pandoc`, che unisce più file Markdown.
