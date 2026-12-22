import json

# Load title → corrected GameId mapping
title_to_correct_id = {}
with open("fixed_list1.txt", "r", encoding="utf-8") as f:
    for line in f:
        if '=' in line:
            correct_id, title = line.strip().split('=', 1)
            title_to_correct_id[title.strip().lower()] = correct_id.strip()

# Load original JSON
with open("games_db.json", "r", encoding="utf-8") as f:
    data = json.load(f)

corrected_data = {}
used_keys = set(data.keys())
used_correct_ids = set()
unmatched_titles = []
conflicted_corrections = []
corrected_count = 0

for old_key, game in data.items():
    props = game.get("Properties", {})
    title = props.get("GameTitle", "").strip()
    norm_title = title.lower()
    correct_id = title_to_correct_id.get(norm_title)

    if correct_id:
        if correct_id not in used_keys and correct_id not in corrected_data:
            # Safe to replace key and ID
            props["GameId"] = correct_id
            corrected_data[correct_id] = game
            used_correct_ids.add(correct_id)
            corrected_count += 1
        else:
            # Conflict: don't change, keep original
            conflicted_corrections.append(f"{title} → {correct_id} (conflict with existing key)")
            corrected_data[old_key] = game
    else:
        # No match
        unmatched_titles.append(title)
        corrected_data[old_key] = game

# Output JSON
with open("games_corrected.json", "w", encoding="utf-8") as f:
    json_string = json.dumps(corrected_data, indent=4, ensure_ascii=False)
    f.write(json_string)

# Logs
with open("unmatched_titles.txt", "w", encoding="utf-8") as f:
    for title in sorted(set(unmatched_titles)):
        f.write(title + "\n")

with open("conflicted_keys.txt", "w", encoding="utf-8") as f:
    for line in conflicted_corrections:
        f.write(line + "\n")

print(f"✅ Final entry count: {len(corrected_data)} (should be exactly 146644)")
print(f"🛠️ Corrected: {corrected_count}")
print(f"🟡 Duplicates or key conflicts (not corrected): {len(conflicted_corrections)}")
print(f"❓ Unmatched titles: {len(unmatched_titles)}")
