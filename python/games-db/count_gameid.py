import json

# Load your JSON file
with open("games_corrected.json", "r", encoding="utf-8") as f:
    data = json.load(f)

# Count top-level keys (which are Game IDs)
count = len(data)

print(f"✅ Total Game ID entries: {count}")
