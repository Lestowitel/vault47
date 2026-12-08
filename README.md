# VAULT47 OS — BUILD 0.5
## Guida pratica per modificare e aggiungere contenuti

Questa guida è pensata per aggiornare VAULT47 OS senza saper programmare. Nella maggior parte dei casi dovrai modificare soltanto i file nella cartella `data`. **Non serve modificare HTML, CSS o JavaScript** per aggiungere o aggiornare i normali contenuti della campagna.

> Consiglio: prima di ogni modifica fai una copia di sicurezza dell'intera cartella del progetto. Se qualcosa va storto, potrai ripristinare la copia.

---

## 1. Aprire il progetto

1. Scarica ed estrai il file ZIP di VAULT47 OS.
2. Apri la cartella del progetto.
3. Per modificare i contenuti, entra nella cartella `data`.
4. Apri i file `.json` con un editor di testo. È consigliato Visual Studio Code, ma va bene anche un editor semplice come Blocco note.

La struttura principale è questa:

```text
VAULT47_OS/
├── index.html              # Pagina principale: non serve modificarla per i contenuti
├── README.md               # Questa guida
├── css/
│   └── style.css           # Aspetto grafico
├── js/
│   └── app.js              # Funzionamento del sito
├── assets/                 # Cartella per eventuali risorse grafiche
└── data/
    ├── campaign.json       # PG, NPC, missioni, luoghi, archivio e stato
    └── terminals/
        └── index.json      # Elenco e contenuti dei terminali
```

## 2. Una regola importante sui file JSON

I file JSON contengono i dati che il sito legge e mostra. Quando li modifichi:

- lascia intatte le parentesi graffe `{ }` e quadre `[ ]`;
- conserva le virgolette doppie `"` attorno a nomi e testi;
- separa gli elementi con una virgola;
- **non mettere una virgola dopo l'ultimo elemento** di un elenco;
- non cancellare per errore una parentesi o una virgoletta.

Esempio corretto di due elementi:

```json
[
  { "id": "npc-01", "name": "Primo contatto" },
  { "id": "npc-02", "name": "Secondo contatto" }
]
```

Se il sito smette di mostrare una sezione dopo una modifica, spesso il problema è una virgola o una parentesi mancante. Puoi annullare l'ultima modifica oppure ripristinare la copia di sicurezza.

---

## 3. Dove si modificano i contenuti

Apri `data/campaign.json`. Qui sono raccolti:

- `status` e `transmission`: stato generale e comunicazione in evidenza;
- `players`: personaggi dei giocatori (PG);
- `missions`: missioni;
- `npcs`: personaggi non giocanti;
- `locations`: luoghi;
- `documents`: archivio.

Ogni sezione è un elenco tra parentesi quadre. Puoi sostituire i segnaposto già presenti oppure aggiungere altri elementi.

### 3.1 Modificare un PG

Cerca la sezione `"players"`. Troverai tre esempi chiamati PG 1, PG 2 e PG 3. Sostituisci i testi mantenendo la struttura.

```json
{
  "id": "pg-01",
  "name": "Nome del personaggio",
  "role": "PERSONAGGIO GIOCATORE",
  "description": "Breve descrizione del personaggio."
}
```

Per aggiungere un quarto PG, copia l'intero blocco, incollalo dopo gli altri e cambia almeno `id`, `name` e `description`. Ogni `id` deve essere diverso dagli altri.

### 3.2 Aggiungere o modificare un NPC

Nella sezione `"npcs"`, ogni NPC usa questa struttura:

```json
{
  "id": "npc-04",
  "name": "Nome NPC",
  "category": "MERCANTE",
  "description": "Chi è e cosa sanno i personaggi di lui.",
  "details": "Dettagli aggiuntivi, se necessari."
}
```

`category` è un'etichetta breve, ad esempio `MERCANTE`, `CONTATTO`, `NEMICO` o `ALLEATO`. `details` è facoltativo: puoi ometterlo oppure lasciarlo vuoto. Per creare un nuovo NPC, copia un blocco esistente, incollalo nell'elenco e assegna un ID mai usato, per esempio `npc-04`.

### 3.3 Aggiungere una missione

Nella sezione `"missions"` inserisci un blocco come questo:

```json
{
  "id": "mission-01",
  "title": "Titolo della missione",
  "status": "ATTIVA",
  "description": "Obiettivo e informazioni note ai giocatori.",
  "details": "Indizi, condizioni o ulteriori dettagli."
}
```

Puoi usare, ad esempio, `ATTIVA`, `COMPLETATA` o `FALLITA` come stato. La schermata STATUS conta come attive le missioni senza stato oppure con stato `ATTIVA`.

### 3.4 Aggiungere un luogo alla mappa

Nella sezione `"locations"` usa questa struttura:

```json
{
  "id": "location-01",
  "name": "Nome del luogo",
  "category": "INSEDIAMENTO",
  "description": "Descrizione breve del luogo.",
  "details": "Informazioni aggiuntive, se necessarie."
}
```

Puoi usare categorie come `INSEDIAMENTO`, `RIFUGIO`, `ROVINE`, `AVAMPOSTO` o quelle che preferisci.

### 3.5 Aggiungere un documento all'archivio

Nella sezione `"documents"` inserisci:

```json
{
  "id": "document-01",
  "title": "Titolo del documento",
  "category": "RAPPORTO",
  "description": "Breve descrizione o anteprima del documento.",
  "details": "Testo aggiuntivo che vuoi mostrare nella scheda."
}
```

In questa build l'archivio mostra schede testuali. Il caricamento e la visualizzazione di allegati come PDF o immagini non sono ancora gestiti da questa sezione.

### 3.6 Aggiornare lo stato e la comunicazione iniziale

All'inizio di `campaign.json` trovi:

```json
"status": "ATTIVA",
"transmission": {
  "title": "NESSUNA NUOVA COMUNICAZIONE",
  "text": "La rete resta in ascolto. In attesa di ulteriori aggiornamenti."
}
```

Modifica i testi tra virgolette per aggiornare lo stato della campagna e il messaggio mostrato nella schermata STATUS. Non eliminare le virgole e le parentesi della struttura `transmission`.

---

## 4. Aggiungere e modificare i terminali

Apri `data/terminals/index.json`. Questo file contiene un elenco di terminali. Ogni terminale è un elemento separato da una virgola.

### 4.1 Terminale testuale

Per un terminale con testo scritto direttamente nel sito, usa:

```json
{
  "id": "terminal-04",
  "title": "ARCHIVIO DELLA STAZIONE",
  "location": "STAZIONE DI SERVIZIO",
  "type": "text",
  "description": "Descrizione visibile nell'elenco dei terminali.",
  "content": "TESTO DEL TERMINALE.\n\nPer andare a capo nel testo usa \\n."
}
```

Il contenuto viene mostrato come testo semplice. Per inserire un nuovo terminale, copia un blocco esistente, incollalo nell'elenco e cambia l'ID: deve essere unico.

### 4.2 Terminale collegato a Google Presentazioni

Per incorporare una presentazione Google, usa il tipo `google-slides` e il suo indirizzo di incorporamento nel campo `embedUrl`:

```json
{
  "id": "terminal-05",
  "title": "DOSSIER RISERVATO",
  "location": "ARCHIVIO ROBCO",
  "type": "google-slides",
  "embedUrl": "https://docs.google.com/presentation/d/ID_PRESENTAZIONE/embed?start=false&loop=false&delayms=3000",
  "description": "Dossier consultabile dal terminale."
}
```

Per ottenere il link corretto, apri la presentazione Google e usa **File → Condividi → Pubblica sul web** oppure recupera il link di incorporamento previsto da Google. Verifica che le autorizzazioni della presentazione consentano ai giocatori di visualizzarla. Sostituisci `ID_PRESENTAZIONE` con l'ID reale: l'indirizzo qui sopra è soltanto un esempio.

Il terminale `LOG SESSIONI DI GIOCO` è già collegato alla presentazione condivisa durante la preparazione del progetto: non cancellare il suo blocco se vuoi conservarlo.

---

## 5. Come aggiungere un nuovo elemento senza rompere l'elenco

Il metodo più semplice è:

1. individua un elemento simile a quello che vuoi creare;
2. seleziona e copia tutto il suo blocco, comprese le parentesi graffe;
3. incollalo subito prima della parentesi quadra `]` che chiude l'elenco;
4. controlla che ci sia una virgola tra il vecchio elemento e quello nuovo;
5. cambia ID e testi;
6. salva il file.

Non riutilizzare lo stesso ID per due elementi. Esempi: `npc-04`, `pg-04`, `mission-02`, `location-01`, `document-01`, `terminal-04`.

## 6. Provare le modifiche

Dopo aver salvato i JSON:

1. apri VAULT47 OS tramite il server o il sito online;
2. ricarica la pagina (F5 o Ctrl+R);
3. apri la sezione che hai modificato;
4. controlla che testi e conteggi siano corretti.

L'apertura diretta di `index.html` con doppio clic (`file://`) può impedire al browser di caricare i JSON. Se le sezioni risultano vuote, non significa necessariamente che i dati siano persi: prova a usare il sito pubblicato o un server locale.

## 7. Pubblicare gli aggiornamenti online

VAULT47 OS è un sito statico: non salva automaticamente le modifiche fatte sul computer e non ha un database. Per rendere gli aggiornamenti visibili a tutti:

1. modifica i file nella tua copia del progetto;
2. salva e prova le modifiche;
3. carica sul servizio che ospita il sito i file aggiornati, mantenendo la stessa struttura di cartelle;
4. attendi la pubblicazione e ricarica il sito.

Se usi GitHub Pages, in genere devi caricare/aggiornare i file nel repository GitHub e confermare il commit. GitHub Pages pubblicherà la versione aggiornata. I giocatori continueranno a usare lo stesso indirizzo del sito.

**Importante:** non caricare soltanto `campaign.json` se hai modificato anche i terminali: in quel caso aggiorna anche `data/terminals/index.json`. Mantieni sempre le cartelle `data`, `css` e `js` nella loro posizione.

---

## 8. Cosa non modificare normalmente

Per aggiornare i contenuti ordinari non è necessario intervenire su:

- `index.html` — struttura delle schermate;
- `css/style.css` — grafica e colori;
- `js/app.js` — logica e funzionamento.

Modificare questi file può cambiare il funzionamento del sito. Fallo solo quando vuoi introdurre una nuova funzione o cambiare l'interfaccia, non per aggiungere un NPC o una missione.

## 9. Limiti della build 0.4

- Non esiste un editor interno: i contenuti si modificano nei file JSON.
- Non c'è un database né una sincronizzazione automatica: per distribuire gli aggiornamenti bisogna ripubblicare i file.
- Le password generali e quelle dei terminali personali non sono ancora presenti in questa build.
- PG, NPC, missioni, luoghi e documenti sono attualmente schede testuali; non sono ancora previste schede dettagliate o allegati multimediali per ciascun elemento.
- I dati del progetto non devono essere considerati privati o protetti da accessi non autorizzati.

---

**VAULT47 OS — BUILD 0.5**  
Guida operativa per il Master. In caso di dubbio, ripristina la copia di sicurezza e modifica un elemento alla volta.

---

## 0. Prima di tutto: come avviare correttamente VAULT47 OS su Windows

**Importante: non aprire `index.html` con un doppio clic.** Il sito legge i contenuti dai file JSON nella cartella `data`. Se viene aperto direttamente come file locale, il browser può bloccare il caricamento e le sezioni sembreranno vuote.

### Metodo semplice

1. Estrai completamente lo ZIP in una cartella del computer (non avviare il sito dall'interno dello ZIP).
2. Apri la cartella `VAULT47_OS_Prototype_04`.
3. Fai doppio clic su `AVVIA_VAULT47_OS.bat`.
4. Si aprirà il browser all'indirizzo `http://127.0.0.1:8000`.
5. Lascia aperta la finestra nera del server mentre usi il sito. Per fermarlo, chiudi quella finestra.

Il file di avvio richiede Python installato sul computer. Se compare un messaggio che segnala che Python non è disponibile, puoi installare Python per Windows oppure usare l'estensione **Live Server** di Visual Studio Code: apri la cartella del progetto, clicca con il tasto destro su `index.html` e scegli **Open with Live Server**.

### Dove si modificano i contenuti

- PG, NPC, missioni, luoghi e documenti: `data/campaign.json`
- Terminali: `data/terminals/index.json`
- Aspetto grafico: `css/style.css`
- Funzionamento dell'interfaccia: `js/app.js`

Per aggiungere un elemento, duplica un oggetto della stessa categoria nel relativo JSON, cambia almeno l'`id` rendendolo unico e modifica i testi. Rispetta virgole, virgolette e parentesi. Dopo aver salvato, aggiorna la pagina del browser.

**Nota sui segnaposto:** PG 1–3, NPC 1–3, LUOGO 1–3 e TERMINALE 02–03 sono esempi da sostituire con i dati della campagna. Le missioni e i documenti restano vuoti finché non vengono inseriti contenuti reali o segnaposto.


## ACCESSO CON PASSWORD (BUILD 0.5)

### Password generale del sito
- Aprire `data/access.json`.
- Modificare il valore di `sitePassword`.
- Questa password viene richiesta prima di visualizzare VAULT47 OS.

Esempio:
```json
{
  "sitePassword": "LA-TUA-PASSWORD-GENERALE",
  "note": "..."
}
```

### Password dei terminali
- Aprire `data/terminals/index.json`.
- Ogni terminale ha un campo `password`.
- Cambiare il valore per assegnare una password diversa a ciascun terminale.
- Per aggiungere un terminale protetto, includere anche il campo `password` nel suo oggetto JSON.

Esempio di terminale:
```json
{
  "id": "terminal-04",
  "title": "TERMINALE PERSONALE PG 3",
  "location": "RIFUGIO",
  "type": "text",
  "description": "Terminale personale.",
  "content": "CONTENUTO DEL TERMINALE.",
  "password": "PASSWORD-DA-SCEGLIERE"
}
```

### Password provvisorie presenti nella build
- Sito: `CAMBIA-VAULT47`
- Terminale personale PG 1: `CAMBIA-PG1`
- Terminale personale PG 2: `CAMBIA-PG2`
- Terminale personale PG 3: `CAMBIA-PG3`
- Il terminale LOG SESSIONI DI GIOCO resta senza password perché è un archivio condiviso.

**IMPORTANTE:** cambiare queste password prima di condividere il sito con i giocatori. Le password sono memorizzate nei file pubblici del sito e controllate dal browser: servono come barriera informale per il gioco di ruolo, non proteggono da chi sa ispezionare i file o il codice. Non inserire informazioni realmente riservate.

Dopo aver modificato i file, caricarli nel repository GitHub sovrascrivendo quelli esistenti e confermare con `Commit changes`. I giocatori dovranno ricaricare il sito.
