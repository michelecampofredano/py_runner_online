<a href="https://github.com/michelecampofredano/py_runner_online/blob/main/README.en.md">
  <img src="https://img.shields.io/badge/LANG-EN-orange" alt="Read in English">
</a>

# 🐍 Universal Python Runner Online (Pyodide)

Un esecutore universale di codice **Python 3.12** interamente client-side, basato su **Pyodide (WebAssembly)** e ospitabile gratuitamente su **GitHub Pages** senza alcun server backend. Ho deciso di crearlo dopo la chiusura dell'insostituibile Trinket.

▶️ **Provalo subito online:** <https://michelecampofredano.github.io/py_runner_online/> <br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;**basic version:** <https://michelecampofredano.github.io/py_runner_online/basicVersion.html>

## ✨ Funzionalità principali

- **Esecuzione Python 100% nel browser:** Utilizza Pyodide v0.26.4 per eseguire script Python direttamente lato client, senza costi di server o configurazioni complesse.

- **Esecuzione completa o parziale (`▶ Esegui riga / selezione`):** Esegui l'intero script (`Ctrl+Invio`) oppure solo il testo selezionato col mouse o la riga corrente (`Ctrl+Shift+Invio`), mantenendo la sessione attiva.

- **Caricamento diretto da GitHub, esplora repository e file locali:** Inserisci qualsiasi link a un file `.py` su GitHub (sia in formato `/blob/` che `raw.githubusercontent.com`), naviga graficamente tra le cartelle di un repository tramite **📂 Sfoglia GitHub** oppure apri uno script direttamente dal tuo computer (**💻 Apri un file locale**).

- **Installazione automatica e manuale dei pacchetti:** Rileva gli `import` presenti nello script (es. `pandas`, `numpy`, `matplotlib`, `requests`) e consente anche di installare manualmente pacchetti Pyodide o PyPI (es. `igraph`, `pillow`) dalla barra in alto.

- **Supporto grafici `Matplotlib` & Cronologia Console:** Renderizza automaticamente i grafici generati in un riquadro dedicato con pulsante **✕ Chiudi grafico** e conserva l'intera cronologia dei comandi finché non clicchi su **Pulisci Console**.

- **Modalità `⚡ Fix HTTPS`:** Risolve in tempo reale gli errori di rete/SSL/CORS tipici degli ambienti WebAssembly, intercettando le chiamate HTTP/HTTPS (`urllib`, `requests`, `pandas.read_csv`, `pandas.read_json`) e utilizzando automaticamente fallback proxy CORS quando necessario.

- **Supporto nativo a `input()` interattivo:** Converte al volo le chiamate sincrone `input(...)` in richieste asincrone, mostrando una barra interattiva direttamente nella console per inserire dati da tastiera senza bloccare il browser.

- **Generatore di `<iframe>` embeddabile (stile Trinket):** Permette di incorporare facilmente qualsiasi script Python in blog, siti web, piattaforme e-learning o documentazione.

## 🚀 Come usare l'applicazione

1. Apri la web app all'indirizzo: [**https://michelecampofredano.github.io/py_runner_online/**](https://michelecampofredano.github.io/py_runner_online/)

2. Nella barra **Script online**, incolla l'URL di un file Python su GitHub e clicca su **Carica da URL**, oppure usa **📂 Sfoglia GitHub** per navigare nel repository o aprire un file locale dal PC.

3. Scegli la modalità di esecuzione:

- **`▶ Esegui Codice` (`Ctrl+Invio`)**: avvia l'intero script nell'ambiente Python standard.

- **`▶ Esegui riga / selezione` (`Ctrl+Shift+Invio`)**: esegue solo la selezione evidenziata o la riga corrente avanzando il cursore.

- **`⚡ Fix HTTPS`**: avvia lo script attivando il bridge di rete per scaricare file CSV/JSON/API esterni senza blocchi CORS.

4. Visualizza l'output, i grafici e rispondi a eventuali richieste `input()` nel pannello **Console Output & Grafici** a destra.

## 🧩 Come incorporare (Embed) uno script sul tuo sito web

Proprio come **Trinket**, puoi incorporare il runner in qualsiasi pagina HTML tramite un tag `<iframe>`. Puoi usare il pannello **Incorpora (Embed stile Trinket)** presente in fondo alla pagina per generarlo con un clic, oppure costruirlo manualmente.

### Esempio base di `<iframe>`

```html
<iframe 
  src="https://michelecampofredano.github.io/py_runner_online/?embed=1&script=https://github.com/michelecampofredano/bollettino_covid_giornaliero/blob/main/bollettino_covid.py&fixhttps=1" 
  width="100%" 
  height="356" 
  frameborder="0" 
  marginwidth="0" 
  marginheight="0" 
  allowfullscreen>
</iframe>
```

### Parametri URL supportati per l'embed

Puoi personalizzare il comportamento dell'iframe combinando i seguenti parametri nella query string (`?...`) all'interno dell'attributo `src="..."` (separati dal carattere `&`), e non come attributi HTML separati sul tag `<iframe>`:

| Parametro | Valori | Descrizione | 
| ----- | ----- | ----- | 
| `embed` | `1` | Attiva la modalità embed (nasconde la sezione di generazione iframe in basso). | 
| `script` | `<URL_GITHUB>` | Precarica automaticamente lo script Python indicato nell'editor. | 
| `view` | `both` \| `output` \| `code` | Sceglie cosa mostrare: entrambi i pannelli (`both`), solo la console (`output`) o solo l'editor (`code`). | 
| `autorun` | `1` | Avvia automaticamente l'esecuzione dello script non appena Pyodide è pronto. | 
| `fixhttps` | `1` | Attiva automaticamente la modalità **⚡ Fix HTTPS** in combinazione con `autorun=1`. | 
| `hidebar` | `1` | Nasconde il campo di inserimento URL nella barra superiore per una vista ancora più pulita. | 

### Esempio completo con `autorun`, `fixhttps`, `hidebar` e `view=output`

Se vuoi incorporare uno script con **avvio automatico**, **modalità Fix HTTPS attiva**, **barra URL nascosta** e **sola console di output**, inserisci tutti i parametri dentro `src`:

```html
<iframe 
  src="https://michelecampofredano.github.io/py_runner_online/?embed=1&script=https://github.com/michelecampofredano/bollettino_covid_giornaliero/blob/main/bollettino_covid.py&fixhttps=1&autorun=1&hidebar=1&view=output" 
  width="100%" 
  height="356" 
  frameborder="0" 
  marginwidth="0" 
  marginheight="0" 
  allowfullscreen>
</iframe>
```

## 🛠️ Installazione sul tuo repository GitHub

Il progetto è composto da un **singolo file (`index.html`)** privo di dipendenze locali:

1. Fai un **Fork** di questo repository oppure scarica il file `index.html`.

2. Vai nelle impostazioni del tuo repository su GitHub: **Settings > Pages**.

3. Sotto **Build and deployment > Branch**, seleziona `main` (cartella `/ (root)`) e salva.

4. Dopo pochi istanti la tua istanza sarà attiva su `https://<tuo-username>.github.io/<nome-repo>/`.


## 📈Ⓡ  Versione R
**Prova anche la versione R:** <https://github.com/michelecampofredano/py_runner_online/blob/main/r_runner_online/README.md>

## 👤 Autore e Repository

**Ideato e sviluppato da:** Michele C.

**Repository GitHub:** <https://github.com/michelecampofredano/py_runner_online>

**Demo Live:** <https://michelecampofredano.github.io/py_runner_online/>

**Portfolio dell'autore:** <https://michelecampofredano.github.io/michele.campofredano/>
