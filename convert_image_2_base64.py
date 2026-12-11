"""
Converte un'immagine da URL online (JPG, PNG, WebP...) in un avatar quadrato 600x600 WebP,
la codifica in base64, la copia negli appunti del browser e mostra l'anteprima.
"""

import base64
import io
import urllib.parse
import numpy as np
from PIL import Image, ImageOps
import matplotlib.pyplot as plt
from pyodide.http import pyfetch
import js

# ======================= IMPOSTAZIONI =======================
# Ritaglio quadrato (puoi lasciare 0 per centrare automaticamente sull'immagine)
LATO = 0          # 0 = usa automaticamente il lato minore dell'immagine (ritaglio quadrato centrato)
CENTRO_X = None   # None = centro orizzontale automatico (oppure inserisci un valore in pixel, es. 455)
TOP = None        # None = centro verticale automatico (oppure inserisci un valore in pixel, es. 100)

DIMENSIONE = 600  # lato finale in pixel
QUALITA = 85      # qualita' WebP (0-100)
# ============================================================


def normalizza_url_github(url: str) -> str:
    url = url.strip()
    if "github.com/" in url and "/blob/" in url:
        url = url.replace("https://github.com/", "https://raw.githubusercontent.com/").replace("/blob/", "/")
    return url


async def scarica_immagine_bytes(url: str) -> bytes:
    url_pulito = normalizza_url_github(url)
    print(f"Scaricamento immagine da: {url_pulito} ...")
    try:
        resp = await pyfetch(url_pulito)
        if not resp.ok:
            raise RuntimeError(f"HTTP {resp.status}")
        return await resp.bytes()
    except Exception as err_diretto:
        print(f"[Info] Download diretto bloccato ({err_diretto}), provo tramite proxy alternativi...")
        encoded = urllib.parse.quote(url_pulito, safe="")
        senza_proto = url_pulito.replace("https://", "").replace("http://", "")
        proxy_candidates = [
            f"https://api.allorigins.win/raw?url={encoded}",
            f"https://api.codetabs.com/v1/proxy?quest={encoded}",
            f"https://wsrv.nl/?url={urllib.parse.quote(senza_proto, safe='')}&output=png",
            f"https://corsproxy.io/?{encoded}"
        ]
        ultimo_errore = err_diretto
        for proxy_url in proxy_candidates:
            try:
                resp = await pyfetch(proxy_url)
                if resp.ok:
                    dati = await resp.bytes()
                    if len(dati) > 100:
                        return dati
                ultimo_errore = f"HTTP {resp.status}"
            except Exception as e:
                ultimo_errore = e
        raise RuntimeError(
            f"Impossibile scaricare l'immagine da nessun proxy ({ultimo_errore}). "
            "Suggerimento: assicurati che il link punti direttamente al file immagine (.jpg/.png/.webp) "
            "oppure caricalo su GitHub e usa il link raw."
        )


def crea_avatar_da_bytes(img_bytes: bytes) -> tuple[bytes, Image.Image]:
    im = Image.open(io.BytesIO(img_bytes))
    im = ImageOps.exif_transpose(im).convert("RGB")
    w, h = im.size
    print(f"Foto originale: {w}x{h}px")

    lato = LATO if LATO and LATO > 0 else min(w, h)
    cx = CENTRO_X if CENTRO_X is not None else w / 2
    x0 = round(cx - lato / 2)
    y0 = TOP if TOP is not None else round((h - lato) / 2)
    x1, y1 = x0 + lato, y0 + lato

    # Se il quadrato esce dalla foto, prolunga i bordi (sfondo uniforme)
    pad_l, pad_r = max(0, -x0), max(0, x1 - w)
    pad_t, pad_b = max(0, -y0), max(0, y1 - h)
    arr = np.pad(np.array(im), ((pad_t, pad_b), (pad_l, pad_r), (0, 0)), mode="edge")
    x0, x1, y0, y1 = x0 + pad_l, x1 + pad_l, y0 + pad_t, y1 + pad_t

    quadrato = Image.fromarray(arr[y0:y1, x0:x1])
    avatar = quadrato.resize((DIMENSIONE, DIMENSIONE), Image.Resampling.LANCZOS)

    buf = io.BytesIO()
    avatar.save(buf, "WEBP", quality=QUALITA, method=6)
    return buf.getvalue(), avatar


def copia_negli_appunti_browser(testo: str) -> bool:
    try:
        ta = js.document.createElement("textarea")
        ta.value = testo
        js.document.body.appendChild(ta)
        ta.select()
        ok = js.document.execCommand("copy")
        js.document.body.removeChild(ta)
        return bool(ok)
    except Exception:
        return False


# Chiede l'URL tramite la barra di input interattivo della console
url_immagine = input("Incolla il link URL dell'immagine da convertire: ").strip()

if not url_immagine:
    print("Nessun URL inserito. Operazione annullata.")
else:
    dati_imm = await scarica_immagine_bytes(url_immagine)
    dati_webp, avatar_img = crea_avatar_da_bytes(dati_imm)

    b64 = base64.b64encode(dati_webp).decode("ascii")
    stringa_data_uri = "data:image/webp;base64," + b64

    print(f"\nWebP generato: {len(dati_webp) / 1024:.1f} KB | Stringa base64: {len(stringa_data_uri)} caratteri")

    if copia_negli_appunti_browser(stringa_data_uri):
        print("Copiato negli appunti del browser! Pronto da incollare in src=\"...\" del tag <img>.")
    else:
        print("Copia automatica bloccata dal browser; trovi la stringa completa qui sotto:")

    print("\n--- STRINGA DATA URI ---")
    print(stringa_data_uri)

    # Mostra l'anteprima dell'avatar 600x600 nel riquadro grafico del runner
    fig, ax = plt.subplots(figsize=(4.5, 4.5))
    ax.imshow(avatar_img)
    ax.set_title(f"Avatar WebP {DIMENSIONE}x{DIMENSIONE}px ({len(dati_webp)/1024:.1f} KB)")
    ax.axis("off")
    plt.tight_layout()
    plt.show()
