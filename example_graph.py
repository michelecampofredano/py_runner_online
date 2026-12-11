# Esempio completamente autonomo per Python 3.12+ su Pyodide (WebAssembly)
import micropip
await micropip.install(["igraph", "matplotlib"])

import matplotlib
matplotlib.use("Agg")  # Backend compatibile con browser / WebAssembly

import sys
import igraph as ig
import matplotlib.pyplot as plt

print("Versione Python attiva:", sys.version.split()[0])
print("Versione igraph attiva:", ig.__version__)

# 1. Dati e creazione del grafo
citta = ["Roma", "Milano", "Napoli", "Torino", "Firenze", "Bologna", "Venezia"]
pop_migliaia = [2755, 1371, 913, 848, 362, 390, 250]

g = ig.Graph(directed=False)
g.add_vertices(len(citta))
g.vs["name"] = citta
g.vs["popolazione"] = pop_migliaia

collegamenti = [
    ("Torino", "Milano", 140),
    ("Milano", "Bologna", 215),
    ("Milano", "Venezia", 270),
    ("Bologna", "Venezia", 155),
    ("Bologna", "Firenze", 105),
    ("Firenze", "Roma", 275),
    ("Roma", "Napoli", 225)
]

for partenza, arrivo, km in collegamenti:
    g.add_edge(partenza, arrivo, distanza=km)

# 2. Calcolo del percorso più breve Torino -> Napoli
partenza, destinazione = "Torino", "Napoli"
percorso_indici = g.get_shortest_paths(partenza, to=destinazione, weights="distanza", output="vpath")[0]
km_totali = g.distances(partenza, destinazione, weights="distanza")[0][0]

print(f"\nPercorso più breve {partenza} -> {destinazione}: {int(km_totali)} km")

# 3. Stile archi e nodi
archi_percorso = set(zip(percorso_indici[:-1], percorso_indici[1:]))
colori_archi = [
    "#e63946" if (e.source, e.target) in archi_percorso or (e.target, e.source) in archi_percorso else "#adb5bd"
    for e in g.es
]
spessori_archi = [
    3.0 if (e.source, e.target) in archi_percorso or (e.target, e.source) in archi_percorso else 1.5
    for e in g.es
]
dimensioni_nodi = [22 + (p / 100) for p in g.vs["popolazione"]]

# 4. Disegno del grafo tramite matplotlib
fig, ax = plt.subplots(figsize=(8, 6))
layout = g.layout("kamada_kawai")

ig.plot(
    g,
    target=ax,
    layout=layout,
    vertex_size=dimensioni_nodi,
    vertex_color="#4ea8de",
    vertex_frame_color="#1d3557",
    vertex_label=g.vs["name"],
    vertex_label_size=10,
    vertex_label_dist=1.8,
    edge_color=colori_archi,
    edge_width=spessori_archi,
    edge_label=[f"{d} km" for d in g.es["distanza"]],
    edge_label_size=8,
    edge_background="white"
)

ax.set_title(f"Rete città italiane (Percorso minimo {partenza} - {destinazione}: {int(km_totali)} km)", fontsize=11, pad=12)
plt.tight_layout()
plt.show()
