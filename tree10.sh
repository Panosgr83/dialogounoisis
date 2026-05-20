#!/bin/bash

# Ρυθμίσεις
ROOT_DIR="/Users/panagiotischoliasmenos/dialogou-noisis"
MAX_DEPTH=10

# Συνάρτηση για εκτύπωση φακέλων μέχρι βάθος
print_structure() {
  local current_dir="$1"
  local depth="$2"
  local indent=""
  
  for ((i=0; i<depth; i++)); do
    indent+="  "
  done

  for item in "$current_dir"/*; do
    base_item="$(basename "$item")"

    # Αν δεν είναι src ή public και είναι φάκελος στο root level, προσπέρασέ το
    if [ "$depth" -eq 0 ] && [ -d "$item" ] && [[ "$base_item" != "src" && "$base_item" != "public" ]]; then
      continue
    fi

    if [ -d "$item" ]; then
      echo "${indent}- 📁 $(basename "$item")" >> "$OUTPUT_FILE"
      if [ "$depth" -lt "$MAX_DEPTH" ]; then
        print_structure "$item" $((depth+1))
      fi
    elif [ -f "$item" ]; then
      echo "${indent}- 📄 $(basename "$item")" >> "$OUTPUT_FILE"
    fi
  done
}

OUTPUT_FILE="folder_structure.txt"
> "$OUTPUT_FILE"

# Εκτέλεση
echo "📂 Δομή φακέλου: $ROOT_DIR" >> "$OUTPUT_FILE"
print_structure "$ROOT_DIR" 0
