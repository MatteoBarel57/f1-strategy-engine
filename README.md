# F1 Strategy Engine

Un motore di simulazione e ottimizzazione delle strategie di gara in Formula 1: combina modelli predittivi (degrado gomme, probabilità Safety Car) con un ottimizzatore che calcola la strategia di pit-stop teoricamente migliore, confrontandola con quella realmente adottata dai team.

> Progetto in sviluppo — work in progress.

## Perché questo progetto

I team di F1 usano software di "strategy simulation" per decidere in tempo reale quando fermarsi ai box. Questo progetto ricostruisce, con dati pubblici, una versione semplificata ma rigorosa dello stesso problema: **decisione ottima sotto incertezza**, lo stesso framework usato in risk management, finanza quantitativa e ricerca operativa.

## Struttura del progetto

```
f1-strategy-engine/
├── data/
│   ├── raw/            # dati grezzi scaricati (cache FastF1, non versionati)
│   └── processed/      # dataset puliti pronti per modellazione
├── src/
│   ├── ingestion/       # scaricamento e parsing dati da FastF1
│   ├── db/              # schema database e utility SQL
│   ├── models/          # modelli predittivi (degrado gomme, SC probability)
│   └── optimization/    # motore di ottimizzazione strategia
├── notebooks/           # esplorazione dati, prototipazione
├── tests/                # test automatici
└── docs/                 # documentazione tecnica estesa
```

## Stato di avanzamento

- [x] Struttura progetto
- [x] Schema database
- [ ] Pipeline di ingestion dati (FastF1)
- [ ] Modello di degrado gomme
- [ ] Modello probabilità Safety Car / pioggia
- [ ] Motore di ottimizzazione strategia
- [ ] Confronto strategia ottima vs reale
- [ ] Dashboard interattiva

## Setup

```bash
python -m venv venv
source venv/bin/activate   # su Windows: venv\Scripts\activate
pip install -r requirements.txt

# Inizializza il database
python -m src.db.init_db

# Test di connessione ai dati F1 (richiede accesso internet)
python -m src.ingestion.test_fastf1_connection
```

## Dati

I dati sono ottenuti tramite [FastF1](https://docs.fastf1.dev/), una libreria Python che espone telemetria, tempi sul giro, stint gomme e meteo per le sessioni di F1 dal 2018 in poi.

## Licenza

MIT
