"""
Script di verifica: scarica i dati di UNA gara di test tramite FastF1
e stampa un riassunto, per confermare che tutto funzioni prima di
costruire la pipeline di ingestion completa.

Uso:
    python -m src.ingestion.test_fastf1_connection
"""
from pathlib import Path
import fastf1

# FastF1 salva localmente le risposte già scaricate (cache), così
# non richiami l'API ogni volta che rilanci lo script durante lo sviluppo.
CACHE_DIR = Path(__file__).resolve().parents[2] / "data" / "raw" / "fastf1_cache"
CACHE_DIR.mkdir(parents=True, exist_ok=True)
fastf1.Cache.enable_cache(str(CACHE_DIR))


def main() -> None:
    # Gara di prova: GP di Monza 2023 (circuito noto, buona per un primo test)
    session = fastf1.get_session(2023, "Monza", "R")
    session.load()

    print("=== Info sessione ===")
    print(f"Evento: {session.event['EventName']}")
    print(f"Data: {session.event['EventDate']}")
    print(f"Giri totali: {session.total_laps}")

    print("\n=== Primi 5 giri registrati ===")
    print(
        session.laps[
            ["Driver", "LapNumber", "LapTime", "Compound", "TyreLife"]
        ].head()
    )

    print("\n=== Meteo (prime righe) ===")
    print(session.weather_data.head())

    print("\nConnessione a FastF1 funzionante correttamente.")


if __name__ == "__main__":
    main()
