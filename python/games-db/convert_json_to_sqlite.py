import json
import sqlite3  # This is built into Python
from pandas import json_normalize

# 1. Load JSON data
with open('games_db.json', encoding='utf-8') as f:
    data = json.load(f)  # Loads entire file

# 2. Convert to flat table structure (handles nested JSON)
df = json_normalize(data)

# 3. Create SQLite database
with sqlite3.connect('games.db') as conn:
    df.to_sql('games', conn, if_exists='replace', index=False)

print(f"Success! Created output.db with {len(df)} rows")