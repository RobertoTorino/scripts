import json
import sqlite3

# Load JSON data
with open('games_db.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

# Connect to SQLite database
conn = sqlite3.connect('games.db')
cursor = conn.cursor()

# Create table with all possible columns
cursor.execute("""
CREATE TABLE IF NOT EXISTS games (
    GameId TEXT PRIMARY KEY,
    ArcadeGame INTEGER DEFAULT 0,
    Eboot TEXT DEFAULT '',
    Favorite INTEGER DEFAULT 0,
    GameTitle TEXT DEFAULT 'Unknown',
    Genre TEXT DEFAULT 'Unknown',
    Icon0 TEXT DEFAULT '',
    Loader TEXT DEFAULT '',
    Param TEXT DEFAULT '',
    Pic1 TEXT DEFAULT '',
    Played INTEGER DEFAULT 0,
    PSN INTEGER DEFAULT 0,
    Format TEXT DEFAULT 'PlayStation 3',
    Publisher TEXT DEFAULT 'Unknown',
    Region TEXT DEFAULT 'Unknown',
    ReleaseDate TEXT DEFAULT 'Unknown',
    Snd0 TEXT DEFAULT ''
)
""")

# Insert data with proper null handling
for game_id, properties in data.items():
    props = properties["Properties"]

    # Ensure all expected fields exist in the dictionary
    default_values = {
        'GameId': game_id,
        'ArcadeGame': 0,
        'Eboot': '',
        'Favorite': 0,
        'GameTitle': 'Unknown',
        'Genre': 'Unknown',
        'Icon0': '',
        'Loader': '',
        'Param': '',
        'Pic1': '',
        'Played': 0,
        'PSN': 0,
        'Format': 'PlayStation 3',
        'Publisher': 'Unknown',
        'Region': 'Unknown',
        'ReleaseDate': 'Unknown',
        'Snd0': ''
    }

    # Update with actual values from JSON
    for key in props:
        if key in default_values:
            default_values[key] = props[key]

    cursor.execute("""
    INSERT OR REPLACE INTO games VALUES (
        :GameId, :ArcadeGame, :Eboot, :Favorite, :GameTitle, :Genre, 
        :Icon0, :Loader, :Param, :Pic1, :Played, :PSN, :Format, 
        :Publisher, :Region, :ReleaseDate, :Snd0
    )
    """, default_values)

conn.commit()
conn.close()
print(f"Success! Imported {len(data)} games into games.db")