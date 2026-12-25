<a href="https://github.com/michelecampofredano/py_runner_online">
  <img src="https://img.shields.io/badge/LANG-IT-87CEEB" alt="Leggi in Italiano">
</a>

# 🐍 Universal Python Runner Online (Pyodide)

A universal **Python 3.12** code runner running 100% client-side on **Pyodide (WebAssembly)**, hostable for free on **GitHub Pages** with no backend server. I built it after the shutdown of the irreplaceable Trinket.

▶️ **Try it online now:** <https://michelecampofredano.github.io/py_runner_online/> <br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;**basic version:** <https://michelecampofredano.github.io/py_runner_online/basicVersion.html>

## ✨ Key Features

- **100% In-Browser Python Execution:** Uses Pyodide v0.26.4 to run Python scripts directly on the client, with no server costs or complex setup.

- **Full or Partial Execution (`▶ Run line / selection`):** Run the entire script (`Ctrl+Enter`) or just the selected text or current line (`Ctrl+Shift+Enter`), keeping the session active.

- **Direct GitHub Loading, Repo Browser & Local Files:** Paste any GitHub `.py` URL (either `/blob/` or `raw.githubusercontent.com`), browse repository folders visually with **📂 Browse GitHub**, or open a script directly from your computer (**💻 Open local file**).

- **Automatic & Manual Package Installation:** Detects `import` statements in your script (e.g., `pandas`, `numpy`, `matplotlib`, `requests`) and also lets you manually install Pyodide or PyPI packages (e.g., `igraph`, `pillow`) from the top bar.

- **`Matplotlib` Plot Support & Console History:** Automatically renders generated charts in a dedicated panel with a **✕ Close plot** button and preserves full command history until you click **Clear Console**.

- **`⚡ Fix HTTPS` Mode:** Resolves WebAssembly network/SSL/CORS issues on the fly by intercepting HTTP/HTTPS calls (`urllib`, `requests`, `pandas.read_csv`, `pandas.read_json`) and automatically falling back to CORS proxies when needed.

- **Native Interactive `input()` Support:** Converts synchronous `input(...)` calls into asynchronous prompts, displaying an interactive bar directly in the console so you can type input without freezing the browser.

- **Embeddable `<iframe>` Generator (Trinket-style):** Makes it easy to embed any Python script in blogs, websites, e-learning platforms, or documentation.

## 🚀 How to Use the App

1. Open the web app at: [**https://michelecampofredano.github.io/py_runner_online/**](https://michelecampofredano.github.io/py_runner_online/)

2. In the **Online script** bar, paste a GitHub Python file URL and click **Load from URL**, or use **📂 Browse GitHub** to navigate the repository or open a local file from your PC.

3. Choose your execution mode:

- **`▶ Run Code` (`Ctrl+Enter`)**: runs the entire script in the standard Python environment.

- **`▶ Run line / selection` (`Ctrl+Shift+Enter`)**: runs only the highlighted selection or current line and advances the cursor.

- **`⚡ Fix HTTPS`**: runs the script with the network bridge enabled to fetch external CSV/JSON/API files without CORS blocks.

4. View output, plots, and respond to any `input()` prompts in the **Console Output & Plots** panel on the right.

## 🧩 How to Embed a Script on Your Website

Just like **Trinket**, you can embed the runner in any HTML page using an `<iframe>` tag. You can use the **Embed (Trinket-style)** panel at the bottom of the page to generate it with one click, or build it manually.

### Basic `<iframe>` Example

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

### Supported Embed URL Parameters

You can customize the iframe behavior by combining the following query string parameters (`?...`) inside the `src="..."` attribute (separated by `&`), rather than as separate HTML attributes on the `<iframe>` tag:

| Parameter | Values | Description | 
| ----- | ----- | ----- | 
| `embed` | `1` | Enables embed mode (hides the bottom iframe generator section). | 
| `script` | `<GITHUB_URL>` | Automatically preloads the specified Python script into the editor. | 
| `view` | `both` \| `output` \| `code` | Chooses what to display: both panels (`both`), console only (`output`), or editor only (`code`). | 
| `autorun` | `1` | Automatically runs the script as soon as Pyodide is ready. | 
| `fixhttps` | `1` | Automatically enables **⚡ Fix HTTPS** mode in combination with `autorun=1`. | 
| `hidebar` | `1` | Hides the URL input field in the top bar for a cleaner view. | 

### Full Example with `autorun`, `fixhttps`, `hidebar`, and `view=output`

To embed a script with **autorun**, **Fix HTTPS enabled**, **hidden URL bar**, and **output console only**, put all parameters inside `src`:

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

## 🛠️ Deploying to Your GitHub Repository

The project is a **single file (`index.html`)** with no local dependencies:

1. **Fork** this repository or download `index.html`.

2. Go to your GitHub repository settings: **Settings > Pages**.

3. Under **Build and deployment > Branch**, select `main` (`/ (root)` folder) and save.

4. After a few moments, your instance will be live at `https://<your-username>.github.io/<repo-name>/`.

## 📈Ⓡ R Version
**Also try the R version:** <https://github.com/michelecampofredano/py_runner_online/blob/main/r_runner_online/README.md>

## 👤 Author & Repository

**Created and developed by:** Michele C.

**GitHub Repository:** <https://github.com/michelecampofredano/py_runner_online>

**Live Demo:** <https://michelecampofredano.github.io/py_runner_online/>

**Author Portfolio:** <https://michelecampofredano.github.io/michele.campofredano/>
