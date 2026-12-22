# Step 1: Read list2.txt into a dictionary {title: correct_id}
title_to_correct_id = {}
with open("list2.txt", "r", encoding="utf-8") as file2:
    for line in file2:
        line = line.strip()
        if '=' in line:
            correct_id, title = line.split('=', 1)
            title_to_correct_id[title.strip()] = correct_id.strip()

# Step 2: Fix list1.txt using the dictionary
fixed_lines = []
with open("list1.txt", "r", encoding="utf-8") as file1:
    for line in file1:
        line = line.strip()
        if '=' in line:
            wrong_id, title = line.split('=', 1)
            corrected_id = title_to_correct_id.get(title.strip())
            if corrected_id:
                fixed_lines.append(f"{corrected_id}={title.strip()}")
            else:
                fixed_lines.append(line)  # fallback to original if no match

# Step 3: Write the result to a new file
with open("fixed_list1.txt", "w", encoding="utf-8") as outfile:
    for line in fixed_lines:
        outfile.write(line + "\n")

print("✅ Fixed IDs written to fixed_list1.txt")
