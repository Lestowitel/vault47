# VAULT47 OS — BUILD 0.6

Portale web statico per la campagna Fallout. I contenuti sono gestiti nei file JSON e pubblicati centralmente tramite GitHub Pages.

## Avvio e pubblicazione

- Per l'uso online, aprire il sito GitHub Pages della campagna.
- Per provare una copia locale, avviare un server locale (ad esempio Live Server in Visual Studio Code). L'apertura diretta di `index.html` con doppio clic può impedire il caricamento dei file JSON.
- Per aggiornare il sito online, caricare nel repository GitHub i file aggiornati mantenendo la struttura delle cartelle e confermare il commit. I giocatori continueranno a usare lo stesso indirizzo.

## Struttura

- `index.html`: schermate e navigazione.
- `css/style.css`: grafica e layout.
- `js/app.js`: funzionamento dell'interfaccia.
- `data/campaign.json`: PG, NPC, missioni, luoghi e archivio.
- `data/terminals/index.json`: terminali e relativi contenuti.
- `data/access.json`: password generale del portale.

## Contenuti già impostati in questa build

- Navigazione: STATUS, MISSIONI, PG, NPC, LUOGHI, ARCHIVIO, TERMINALI, STRUMENTI.
- PG: Ian Mclain, Ash Calder, Livia Folger.
- Luogo iniziale: Vault 47.
- NPC iniziale: Richard Oseo, Sovrintendente Vault.
- Archivio: schede reperto con collegamenti esterni, inclusi modelli 3D Sketchfab della holotape e del fusion core e una ricerca generale Fallout.
- LOG SESSIONI DI GIOCO: lettore espanso a tutta finestra, con comando SCHERMO INTERO per attivare anche la modalità fullscreen del browser.

## Modificare i contenuti

Aprire `data/campaign.json` con un editor di testo.

- `players`: nomi e descrizioni dei PG.
- `npcs`: nome, categoria e descrizione degli NPC.
- `locations`: luoghi conosciuti.
- `missions`: missioni.
- `documents`: elementi dell'archivio.

Per aggiungere un elemento, duplicare un blocco della stessa sezione, assegnare un `id` unico e modificare i campi. Non eliminare virgolette, parentesi o virgole. Il campo `details` è facoltativo.

### Aggiungere un reperto/link all'ARCHIVIO

Ogni elemento dell'archivio può avere un collegamento esterno. Esempio:

```json
{
  "id": "prop-04",
  "title": "Nome del reperto",
  "category": "REPERTO 3D",
  "description": "Descrizione visibile ai giocatori.",
  "url": "https://esempio.com/modello",
  "linkLabel": "ESAMINA REPERTO"
}
```

Il collegamento si apre in una nuova scheda. L'archivio non ospita direttamente il modello 3D: mostra il link alla pagina esterna del reperto.

### Modificare i terminali

Aprire `data/terminals/index.json`. I terminali testuali usano `type: "text"` e il campo `content`. Le presentazioni Google usano `type: "google-slides"` e `embedUrl` con l'indirizzo di incorporamento. Il terminale LOG SESSIONI DI GIOCO è già collegato alla presentazione condivisa.

I tre terminali personali sono già rinominati:
- TERMINALE PERSONALE — IAN MCLAIN
- TERMINALE PERSONALE — ASH CALDER
- TERMINALE PERSONALE — LIVIA FOLGER

Le password personali restano associate ai rispettivi terminali e possono essere cambiate nel campo `password` del relativo oggetto JSON.

## Password

- Password generale: modificare `sitePassword` in `data/access.json`.
- Password dei terminali personali: modificare il campo `password` in `data/terminals/index.json`.

Le password sono un deterrente informale lato browser, non una protezione reale: sono leggibili da chi ispeziona i file pubblicati. Non inserire dati realmente riservati. Il terminale LOG SESSIONI DI GIOCO resta condiviso e senza password.

## Note sul terminale LOG SESSIONI DI GIOCO

Quando si apre il terminale, il lettore si espande per occupare la finestra disponibile. Il pulsante **SCHERMO INTERO** attiva la modalità fullscreen del browser, se supportata. Il pulsante **CHIUDI TERMINALE** torna all'elenco dei terminali.

## Backup

Prima di modificare i JSON o sostituire i file online, conservare una copia della cartella del progetto. Per pubblicare un aggiornamento, non cambiare la struttura delle cartelle `data`, `css` e `js`.

---

**VAULT47 OS — BUILD 0.6**


## BUILD 0.7 — immagini e terminali personali

### Immagini di PG, NPC e luoghi
Le schede mostrano una miniatura fissa (104 × 130 px su desktop; ridotta su schermi piccoli). Le immagini sono in `assets/portraits/`. Per sostituire un ritratto, mantieni esattamente il nome del file e sostituisci il file SVG con un'immagine JPG, PNG o WebP aggiornando anche l'estensione nel campo `image` del relativo elemento in `data/campaign.json`; in alternativa, conserva il nome `.svg` e sostituisci il contenuto con un SVG valido. Non modificare le dimensioni CSS se vuoi mantenere tutte le miniature uniformi.

File ritratti attuali: `pg-ian-mclain.svg`, `pg-ash-calder.svg`, `pg-livia-folger.svg`, `npc-richard-oseo.svg`, `npc-npc-02.svg`, `npc-npc-03.svg`, `luogo-vault-47.svg`, `luogo-loc-02.svg`, `luogo-loc-03.svg`.

### Anteprime Archivio
Le anteprime sono in `assets/archive/` e hanno dimensioni visive fisse (150 × 108 px). Sostituisci `anteprima-holotape.svg`, `anteprima-fusion-core.svg` e `anteprima-catalogo.svg` mantenendo i nomi, oppure modifica il campo `image` in `data/campaign.json`. Il collegamento esterno resta separato: cliccando il pulsante si apre il modello su Sketchfab.

### Terminali personali
`data/terminals/index.json` contiene il LOG SESSIONI condiviso e i tre terminali Google Slides personali. Le password provvisorie restano `CAMBIA-PG1`, `CAMBIA-PG2`, `CAMBIA-PG3`; cambiale se necessario. Per visualizzare le presentazioni, nelle impostazioni di condivisione Google Slides deve essere consentita la visualizzazione agli utenti che dispongono del link. I terminali personali sono incorporati nella pagina, ma i contenuti restano ospitati da Google.


## Immagini PNG modificabili in Photoshop

Tutti i segnaposto sono PNG separati. Ritratti: `assets/portraits/` (320 × 400 px). Anteprime archivio: `assets/archive/` (450 × 320 px). Apri il PNG in Photoshop, sostituisci l’immagine e salva mantenendo lo stesso nome file. Il sito mantiene le dimensioni dei riquadri e adatta automaticamente il ritaglio. Non modificare i percorsi nel file `data/campaign.json`.


## BUILD 0.9 — nuove funzioni

- **COMBAT**: guida rapida basata sulle Free Basic Rules ufficiali di Fallout: The Roleplaying Game. Include turno, azioni minori/maggiori, AP, attacchi, portate e regole speciali. È una sintesi di consultazione e non sostituisce il manuale.
- **Missione attiva**: “Indagare chi c'è dietro questi messaggi”.
- **Schede espandibili**: cliccando sulle immagini di PG, NPC e luoghi si apre una finestra con immagine e descrizione. I dati restano in `data/campaign.json`.
- **STRUMENTI**: generatori ampliati con combinazioni casuali predefinite, senza servizi AI esterni.
- **TERMINALI**: aggiunto un terminale di addestramento con minigioco di hacking a parole e tentativi limitati. I terminali Google Slides e le password personali già presenti restano invariati.
- **Iconografia**: simboli verdi in stile RobCo nella navigazione e nelle intestazioni.

### Modificare la guida COMBAT
La sintesi è contenuta in `data/combat.json`, separata dall'interfaccia. La pagina si aggiorna leggendo quel file. Prima di modificare una regola, confrontarla con l'edizione del manuale utilizzata al tavolo.

### Minigioco hacking
Il terminale “TERMINALE DI ADDESTRAMENTO // HACKING” è una simulazione autonoma. Scegli una parola; il valore di affinità indica quante lettere coincidono nella stessa posizione. Il puzzle non modifica le password del sito o dei terminali personali.

### Riferimenti regole
- Modiphius, Fallout: The Roleplaying Game Core Rulebook: https://modiphius.net/en-us/products/falloutrpg_corerulebook-pdf
- Fallout RPG Free Basic Rules, Rounds and Turns (Roll20 Compendium): https://app.roll20.net/compendium/fallout/Rounds%20and%20Turns

**VAULT47 OS — BUILD 0.9**


## Build 0.10 — aggiornamento interfaccia e terminali
- Rimossa completamente la sezione STRUMENTI e i generatori casuali.
- Aggiunto un cursore verde in stile RobCo tramite SVG incorporato nel CSS.
- Elenco TERMINALI compatto a due colonne su desktop e una colonna su schermi piccoli.
- Aggiunti sei collegamenti Google Slides: Dossier M. Wren; Dip. Salute Mentale Vault 47; Archivio censura contenuti Vault 47; Terminale laboratorio riservato; Terminale laboratorio segreto — Livello 3; Terminale Sovrintendente.
- Conservati i terminali precedenti, compreso il simulatore di hacking e i terminali personali.
