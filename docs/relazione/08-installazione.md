# 8. Installazione

> **GUIDA** (da togliere) – Scrive: **C** – circa 0,5 pagine
> - Il regolamento chiede di indicare qui le "operazioni particolari" necessarie per installare il sito.
> - Provare i passi su una cartella vuota, seguendo solo ciò che è scritto qui.

1. Copiare i file del sito nella cartella pubblica del server. I link sono relativi: va bene qualsiasi cartella.
2. Importare `db/dump.sql` nel database, per esempio da phpMyAdmin.
3. Copiare `php/config.example.php` in `php/config.php` e inserire le credenziali del database.
4. Controllare i permessi: 755 per le cartelle, 644 per i file.
5. _[altre operazioni, se servono]_

## Appunti

- Se `dump.sql` inizia con `USE <login>;`, scrivere qui che va cambiato il nome del database.
- _[...]_
