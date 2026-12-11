# 1. Configurazione e installazione da repository webR

options(webr.show_menu = FALSE)

if (!require("igraph", quietly = TRUE)) {

  webr::install("igraph", repos = https://r-wasm.org)

}

library(igraph)

 

# 2. Caricamento dei dati

dati_testo <- "

AL,GR,4

AL,IT,2

AM,GR,1

AM,UK,1

AT,BE,1

AT,CN,1

AT,CZ,3

AT,DE,12

AT,ES,2

AT,HU,4

AT,IE,1

AT,IT,4

AT,NL,1

AT,NO,1

AT,PL,5

AT,RO,1

AT,SI,1

AT,UK,3

BA,SI,1

BE,CH,2

BE,CZ,1

BE,DE,9

BE,ES,11

BE,FI,1

BE,FR,19

BE,GR,1

BE,IT,2

BE,NL,1

BE,NO,1

BE,PL,1

BE,PT,1

BE,RO,3

BE,SE,3

BE,SI,1

BE,TR,4

BE,UK,19

BG,CY,1

BG,CZ,1

BG,DE,9

BG,ES,1

BG,FR,2

BG,IT,6

BG,NL,3

BG,PL,1

BG,RO,4

BG,RS,6

BG,SI,1

BG,UK,6

BY,LT,4

CA,CZ,3

CH,CZ,1

CH,DE,2

CH,ES,1

CH,FR,2

CH,HU,2

CH,IT,1

CH,NL,1

CH,SE,1

CH,UK,2

CL,DE,1

CN,DE,1

CN,DK,10

CN,FR,4

CN,PL,1

CN,SE,1

CN,UK,1

CY,GR,3

CY,PL,2

CY,RU,1

CY,UK,2

CZ,DE,11

CZ,DK,1

CZ,EE,1

CZ,ES,3

CZ,FR,4

CZ,GR,2

CZ,HU,1

CZ,IL,1

CZ,IT,4

CZ,JP,2

CZ,NO,1

CZ,PL,8

CZ,PT,2

CZ,RU,2

CZ,SE,2

CZ,SK,16

CZ,TR,2

CZ,UK,24

DE,DK,8

DE,EE,3

DE,ES,54

DE,FI,6

DE,FR,33

DE,GR,11

DE,HR,1

DE,HU,11

DE,IE,2

DE,IL,5

DE,IN,1

DE,IT,25

DE,KR,1

DE,LT,4

DE,LV,3

DE,MK,1

DE,MT,4

DE,NL,18

DE,NO,4

DE,PL,41

DE,PT,1

DE,RO,3

DE,RS,2

DE,RU,4

DE,SE,10

DE,SI,4

DE,SK,3

DE,TR,10

DE,UA,1

DE,UK,39

DK,EE,2

DK,ES,8

DK,FI,1

DK,FR,1

DK,GR,1

DK,HU,2

DK,IS,1

DK,LT,1

DK,LV,1

DK,NL,4

DK,NO,2

DK,PL,2

DK,RO,1

DK,RS,4

DK,SE,7

DK,SI,1

DK,TR,1

DK,UK,13

EE,FI,1

EE,FR,1

EE,GR,1

EE,LT,1

EE,LV,2

EE,RS,1

EE,SE,1

EE,SI,1

ES,FI,6

ES,FR,26

ES,GR,17

ES,HU,7

ES,IE,2

ES,IL,4

ES,IN,1

ES,IT,26

ES,KR,1

ES,LV,1

ES,MK,2

ES,MX,6

ES,NL,22

ES,NO,1

ES,PL,10

ES,PT,7

ES,RO,1

ES,RS,4

ES,RU,1

ES,SE,7

ES,SK,4

ES,TN,1

ES,TR,20

ES,UK,28

FI,FR,1

FI,GR,1

FI,HR,1

FI,IS,1

FI,IT,1

FI,LV,2

FI,PL,3

FI,RO,3

FI,RU,3

FI,SE,3

FI,TR,2

FI,UK,3

FR,GR,5

FR,HR,1

FR,HU,1

FR,IL,1

FR,IT,22

FR,JP,1

FR,KR,1

FR,LT,1

FR,LV,1

FR,MX,1

FR,NL,5

FR,NO,1

FR,PL,12

FR,RO,4

FR,RS,1

FR,RU,2

FR,SE,1

FR,SK,2

FR,TN,1

FR,TR,6

FR,UK,19

GR,HR,3

GR,HU,2

GR,IL,1

GR,IT,2

GR,NO,1

GR,RO,1

GR,TR,4

GR,UK,7

HR,HU,8

HR,IT,4

HR,PL,1

HR,PT,2

HR,RS,3

HR,SE,1

HR,SI,2

HR,SK,1

HR,UK,3

HU,IT,4

HU,NL,3

HU,PL,1

HU,RO,14

HU,RS,3

HU,SE,1

HU,SK,6

HU,TR,2

HU,UA,1

HU,UK,7

IE,NL,2

IE,PL,1

IE,PT,1

IE,SI,1

IE,UK,4

IL,IT,11

IL,KR,1

IL,LT,2

IL,PL,2

IL,SI,1

IL,UK,3

IN,PL,1

IN,SE,1

IS,LT,1

IS,NO,2

IS,PT,1

IS,SE,1

IS,UK,1

IT,LT,2

IT,LV,1

IT,MT,2

IT,NL,5

IT,NO,1

IT,PL,15

IT,PT,2

IT,RO,5

IT,RS,2

IT,RU,7

IT,SE,4

IT,SI,7

IT,SK,1

IT,TR,8

IT,UK,22

IT,US,1

JP,LT,1

JP,SE,1

KR,PL,1

KR,UK,1

LT,LV,2

LT,PL,4

LT,SE,6

LT,TR,1

LU,SI,1

LV,PL,4

LV,SE,2

LV,UA,1

LV,UK,2

ME,RS,1

MK,RS,2

MK,SI,1

MK,UA,1

MT,PL,1

MT,UK,1

NL,NO,1

NL,PL,8

NL,PT,6

NL,SE,5

NL,SI,2

NL,TR,3

NL,UK,11

NO,SE,4

NO,TR,4

NO,UK,4

PL,PT,4

PL,RO,3

PL,SE,4

PL,SI,2

PL,SK,4

PL,TR,3

PL,UK,15

PT,SE,2

PT,SK,1

PT,TR,2

PT,UK,4

RO,RS,2

RO,TR,3

RO,UK,10

RS,SI,2

RS,TR,9

RS,UK,4

RU,SE,1

RU,SI,1

SE,TR,10

SE,UK,6

SI,UK,3

SK,UK,1

TR,UA,2

TR,UK,8

UK,US,1

"

 

df <- read.csv(

  text = dati_testo,

  header = FALSE,

  col.names = c("from", "to", "weight"),

  strip.white = TRUE

)

 

# 3. Creazione del grafo

g <- graph_from_data_frame(df, directed = FALSE)

 

# 4. Proprietà grafiche per migliorare la leggibilità

V(g)$size <- sqrt(strength(g)) * 1.3 + 4

E(g)$width <- (E(g)$weight / max(E(g)$weight)) * 8 + 0.4

 

# 5. Disegno del grafo

set.seed(42)

plot(

  g,

  layout = layout_with_fr(g),

  vertex.color = "skyblue",

  vertex.frame.color = "steelblue",

  vertex.label.cex = 0.7,

  vertex.label.color = "black",

  vertex.label.font = 2,

  edge.color = adjustcolor("gray40", alpha.f = 0.45),

  main = "Rete delle connessioni tra Paesi"

)

 
