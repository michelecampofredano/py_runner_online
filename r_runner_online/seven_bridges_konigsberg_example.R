library(igraph)

# 1. Definisci i 7 ponti con sponde e nomi storici (per la stampa in console)
dati_ponti <- data.frame(
  id = 1:7,
  from = c(
    "Isola (Kneiphof)", "Isola (Kneiphof)",
    "Isola (Kneiphof)", "Isola (Kneiphof)",
    "Isola (Kneiphof)", "Riva Nord", "Riva Sud"
  ),
  to = c(
    "Riva Nord", "Riva Nord",
    "Riva Sud",  "Riva Sud",
    "Terra Est", "Terra Est", "Terra Est"
  ),
  nome_ponte = c(
    "Krämerbrücke (Ponte dei Mercanti)",
    "Schmiedebrücke (Ponte dei Fabbri)",
    "Grüne Brücke (Ponte Verde)",
    "Köttelbrücke (Ponte delle Interiora)",
    "Honigbrücke (Ponte del Miele)",
    "Holzbrücke (Ponte di Legno)",
    "Hohe Brücke (Ponte Alto)"
  )
)

# 2. Crea il multigrafo non orientato
g <- graph_from_data_frame(dati_ponti[, c("from", "to")], directed = FALSE)
gradi <- degree(g)
nodi_dispari <- sum(gradi %% 2 != 0)

# 3. Stampa in console la storia, i 7 ponti numerati e il commento al grafico
cat(
  "====================================================================\n",
  "STORIA E IMPORTANZA DEL PROBLEMA DEI 7 PONTI DI KÖNIGSBERG (1736)\n",
  "====================================================================\n",
  "Nel XVIII secolo, nella città prussiana di Königsberg (oggi Kaliningrad),\n",
  "il fiume Pregel divideva la città in quattro aree collegate da sette ponti.\n",
  "Gli abitanti si chiedevano se fosse possibile fare una passeggiata\n",
  "attraversando ogni ponte una e una sola volta.\n\n",
  "COSA HA PORTATO QUESTO ESEMPIO:\n",
  "Nel 1736 Leonhard Euler (Eulero) risolse l'enigma ignorando le distanze\n",
  "fisiche e trasformando le aree urbane in NODI e i ponti in ARCHI.\n",
  "Questa astrazione ha fondato due branche della matematica moderna:\n",
  "1. La TEORIA DEI GRAFI (alla base di GPS, internet, social network e logistica).\n",
  "2. La TOPOLOGIA (lo studio delle proprietà geometriche invarianti).\n\n",
  "ELENCO DEI 7 PONTI STORICI (numerati come nel grafico):\n",
  paste0(" [", dati_ponti$id, "] ", dati_ponti$nome_ponte,
         " -> collega ", dati_ponti$from, " e ", dati_ponti$to, collapse = "\n"),
  "\n\n",
  "COMMENTO AL GRAFICO GENERATO:\n",
  "- I 4 rettangoli arancioni rappresentano le 4 masse terrestri della città.\n",
  "- Le 7 linee curve rappresentano i ponti (curvate per distinguere i doppi collegamenti).\n",
  "- Il numero di archi che tocca ogni nodo (GRADO) è:\n",
  paste0("  * ", names(gradi), ": grado ", gradi, " (dispari)", collapse = "\n"),
  "\n- CONCLUSIONE MATEMATICA: Per percorrere tutti gli archi una sola volta\n",
  "  (cammino euleriano), i nodi con grado dispari possono essere al massimo 2.\n",
  "  Qui tutti e ", nodi_dispari, " i nodi hanno grado dispari: la passeggiata\n",
  "  è quindi matematicamente IMPOSSIBILE.\n",
  "====================================================================\n",
  sep = ""
)

# 4. Disegna il grafo con la visualizzazione pulita originale
plot(
  g,
  layout = layout_nicely(g),
  vertex.label = paste0(V(g)$name, "\n(grado: ", gradi, ")"),
  vertex.shape = "rectangle",
  vertex.size = 75,
  vertex.size2 = 30,
  vertex.color = "#fff3e0",
  vertex.frame.color = "#e65100",
  vertex.label.cex = 0.85,
  vertex.label.color = "black",
  vertex.label.family = "sans",
  edge.label = dati_ponti$id,      # Numeri 1..7 puliti al posto dei testi lunghi
  edge.label.cex = 0.85,
  edge.label.color = "#1565c0",
  edge.curved = curve_multiple(g),
  edge.color = "#37474f",
  edge.width = 2.5,
  main = "I sette ponti di Königsberg"
)
