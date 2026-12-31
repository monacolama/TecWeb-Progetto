# 3. Progettazione

## 3.1 Architettura dell'informazione

> **GUIDA** (da togliere) – Scrive: **B** – circa 1 pagina
> - Quali pagine ci sono e come sono collegate? (figura con la mappa del sito)
> - Come sono organizzati i prodotti: per categoria, per ordine alfabetico, con filtri? Perché?
> - Quante voci ha il menu e quanti livelli il sito? Quanti click servono per ordinare?
> - Come fa l'utente a capire dove si trova, dove può andare e di cosa parla la pagina?

_Figura [n] – Mappa del sito: [...]_

## 3.2 Layout e scelte grafiche

> **GUIDA** (da togliere) – Scrive: **A** – circa 1,5 pagine, immagini comprese
> - Come è disposta la pagina e come cambia da telefono a computer? A quali larghezze, e perché?
> - Quali colori e quali caratteri, e perché sono leggibili?
> - Schermate delle pagine principali: telefono, computer e stampa.

| Elemento | Colore | Sfondo | Contrasto | Minimo richiesto |
|---|---|---|---|---|
| Testo | _[...]_ | _[...]_ | _[...]_ | 4,5:1 |
| Link | _[...]_ | _[...]_ | _[...]_ | 4,5:1 |
| Link visitato | _[...]_ | _[...]_ | _[...]_ | 4,5:1 |
| Link nel menu | _[...]_ | _[...]_ | _[...]_ | 4,5:1 |
| Messaggio di errore | _[...]_ | _[...]_ | _[...]_ | 4,5:1 |
| Bordo dei campi e focus | _[...]_ | _[...]_ | _[...]_ | 3:1 |

## 3.3 Database

> **GUIDA** (da togliere) – Scrive: **C** – circa 1 pagina
> - Quali tabelle ci sono e come sono collegate? (figura con lo schema)
> - Perché il database è in forma normale? Spiegarlo con un esempio nostro.
> - Cosa succede quando si elimina un utente, un prodotto o un ordine?

_Figura [n] – Schema del database: [...]_

## Appunti

Spunti dalla [bozza del database](../divisione-lavoro.md#bozza-del-database), da confermare:
- 3.3: il prezzo sta anche in `order_item`, perché registra quanto è stato pagato.
- 3.3: un prodotto già ordinato non si cancella, si segna come non disponibile.
- _[...]_
