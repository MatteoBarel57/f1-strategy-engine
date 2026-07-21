"""
Script di ingestion: scarica le gare delle stagioni 2023 e 2024
tramite FastF1 e le salva nel database. Sicuro da rilanciare: salta
le gare gia' presenti nel database.

Uso:
    python -m src.ingestion.test_fastf1_connection
"""
import os
import sqlite3
import fastf1
import pandas as pd

os.makedirs("fastf1_cache", exist_ok=True)
fastf1.Cache.enable_cache("fastf1_cache")

conn = sqlite3.connect("f1_data.db")

# Controlliamo quali gare sono gia' state salvate, per non riscaricarle
try:
    existing = pd.read_sql("SELECT DISTINCT season, round FROM laps", conn)
    already_downloaded = set(zip(existing["season"], existing["round"]))
except Exception:
    already_downloaded = set()

gare_per_stagione = {
    2023: range(1, 23),
    2024: range(1, 25),
}

for season in gare_per_stagione:
    for round_number in gare_per_stagione[season]:

        if (season, round_number) in already_downloaded:
            print(f"Gia' presente: {season} round {round_number}, salto.")
            continue

        print(f"\nScarico {season} - round {round_number}...")

        try:
            session = fastf1.get_session(season, round_number, "R")
            session.load()

            laps = session.laps.copy()
            laps["season"] = session.event["EventDate"].year
            laps["round"] = session.event["RoundNumber"]

            laps.to_sql("laps", conn, if_exists="append", index=False)
            print(f"Salvato: {session.event['EventName']}")

        except Exception as errore:
            print(f"FALLITO ({season} round {round_number}): {errore}")

conn.close()
print("\nFatto! Tutte le gare processate.")