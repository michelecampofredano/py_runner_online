<a href="https://github.com/michelecampofredano/py_runner_online/blob/main/r_runner_online/README.md">
  <img src="https://img.shields.io/badge/LANG-IT-87CEEB" alt="Leggi in Italiano">
</a>


# R Runner Online (webR)

An interactive environment to run **R** code directly in the browser using **webR (WebAssembly)**, with no dedicated backend server required. It allows you to run scripts, install CRAN/webR packages (such as `igraph`), and view both text output and plots rendered on a `<canvas>`.

🔗 **Live Page (Demo / App):**  
[https://michelecampofredano.github.io/py_runner_online/r_runner_online](https://michelecampofredano.github.io/py_runner_online/r_runner_online)

---

## Key Features

* **Client-Side R Execution:** Uses the `webR` WebAssembly runtime directly inside the user's browser.
* **Manual Package Installation:** Lets you install compatible packages from the CRAN/webR repository (e.g., `igraph`, `dplyr`, `ggplot2`) via the top bar or directly in your script using `webr::install("package_name")`.
* **Load Scripts from URL:** Supports loading external `.R` files (including automatic conversion of GitHub `blob` links into `raw` URLs).
* **Text and Graphical Output:** Captures `stdout`, `stderr`, messages/warnings, and renders R plots into a dedicated `<canvas>` panel.
* **Embed Mode:** Ideal for embedding into **Blogger** posts or web pages via `<iframe>`.

---

## Supported URL Parameters

You can customize the page behavior by adding parameters to the URL query string:

| Parameter | Value | Description |
| :--- | :--- | :--- |
| `embed` | `1` | Hides the code editor and displays only the output and plot area. |
| `hidebar` | `1` | Hides the full top bar, leaving a floating **Run** button. |
| `script` | `URL` | Automatically downloads the `.R` script from the specified URL (URL-encoded). |
| `autorun` | `1` | Automatically runs the script as soon as `webR` is connected. |

---

## Embed Example (`<iframe>`) for Blogger or Websites

To display only the output and the run button inside an article (for example, on Blogger), you can use the following code:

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

## Using with `igraph`

1. Wait until the top indicator says **webR connected and ready**.
2. Type `igraph` into the *Package* field at the top and click **Install package**.
3. Load the package in your code with `library(igraph)` and run the script (`▶ Run` or `Ctrl + Enter`).

## 👤 Author & Repository

* **Created and developed by:** Michele C.

* **GitHub Repository:** <https://github.com/michelecampofredano/py_runner_online/blob/main/r_runner_online>

* **Live Demo:** <https://michelecampofredano.github.io/py_runner_online/r_runner_online/>

* **Author Portfolio:** <https://michelecampofredano.github.io/michele.campofredano/>
