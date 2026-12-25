<a href="https://github.com/michelecampofredano/py_runner_online/blob/main/r_runner_online/README.en.md">
  <img src="https://img.shields.io/badge/LANG-EN-orange" alt="Read in English">
</a>


# R Runner Online (webR)

Ambiente interattivo per eseguire codice **R** direttamente nel browser tramite **webR (WebAssembly)**, senza necessità di un server backend dedicato. Permette di eseguire script, installare pacchetti CRAN/webR (come `igraph`) e visualizzare sia l'output testuale sia i grafici generati su `<canvas>`.

🔗 **Pagina online (Demo / App):**  
[https://michelecampofredano.github.io/py_runner_online/r_runner_online](https://michelecampofredano.github.io/py_runner_online/r_runner_online)

---

## Funzionalità principali

* **Esecuzione R lato client:** utilizza il runtime WebAssembly di `webR` direttamente nel browser dell'utente.
* **Installazione pacchetti manuale:** consente di installare pacchetti compatibili dal repository CRAN/webR (es. `igraph`, `dplyr`, `ggplot2`) tramite l'apposita barra in alto oppure direttamente nello script con `webr::install("nome_pacchetto")`.
* **Caricamento script da URL:** supporta il caricamento di file `.R` esterni (inclusa la conversione automatica dei link GitHub `blob` in URL `raw`).
* **Output testuale e grafico:** cattura `stdout`, `stderr`, messaggi/avvisi e renderizza i grafici R in un riquadro `<canvas>` dedicato.
* **Modalità Embed:** ideale per essere incorporato in articoli **Blogger** o pagine web tramite `<iframe>`.

---

## Parametri URL supportati

Puoi personalizzare il comportamento della pagina aggiungendo parametri nella query string dell'URL:

| Parametro | Valore | Descrizione |
| :--- | :--- | :--- |
| `embed` | `1` | Nasconde l'editor di codice e mostra esclusivamente l'area di output e grafici. |
| `hidebar` | `1` | Nasconde la barra superiore completa lasciando un pulsante flottante **Esegui**. |
| `script` | `URL` | Scarica automaticamente lo script `.R` dall'indirizzo indicato (codificato in URL). |
| `autorun` | `1` | Esegue automaticamente lo script subito dopo la connessione di `webR`. |

---

## Esempio di incorporamento (`<iframe>`) per Blogger o siti web

Per mostrare solo l'output e il pulsante di esecuzione all'interno di un articolo (ad esempio su Blogger), puoi usare il seguente codice:

```html
<iframe
  src="https://michelecampofredano.github.io/py_runner_online/r_runner_online/index.html?embed=1&amp;hidebar=1&amp;autorun=1&amp;script=https%3A%2F%2Fgithub.com%2Fmichelecampofredano%2Fpy_runner_online%2Fblob%2Fmain%2Fr_runner_online%2Fseven_bridges_konigsberg_example.R"
  width="100%"
  height="420"
  frameborder="0"
  marginwidth="0"
  marginheight="0"
  allowfullscreen>
</iframe>
```

---

## Utilizzo con `igraph`

1. Attendi che l'indicatore in alto diventi **webR connesso e pronto**.
2. Scrivi `igraph` nel campo *Pacchetto* in alto e clicca su **Installa pacchetto**.
3. Carica il pacchetto nel tuo codice con `library(igraph)` ed esegui lo script (`▶ Esegui` oppure `Ctrl + Invio`).

## 👤 Autore e Repository

* **Ideato e sviluppato da:** Michele C.

* **Repository GitHub:** <https://github.com/michelecampofredano/py_runner_online/blob/main/r_runner_online>

* **Demo Live:** <https://michelecampofredano.github.io/py_runner_online/r_runner_online/>

* **Portfolio dell'autore:** <https://michelecampofredano.github.io/michele.campofredano/>
