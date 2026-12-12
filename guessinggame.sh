#!/usr/bin/env bash

# Count regular files in the current directory, including hidden files.
count_files() {
    local file count=0
    shopt -s nullglob dotglob
    for file in *; do
        if [[ -f "$file" ]]; then
            count=$((count + 1))
        fi
    done
    printf '%s\n' "$count"
}

# Keep asking until the user guesses correctly.
total=$(count_files)
echo "How many files are in the current directory?"
while true; do
    read -r -p "Enter your guess: " guess || exit 1
    if [[ ! $guess =~ ^0*([0-9]+)$ ]]; then
        echo "Please enter a non-negative integer."
        continue
    fi
    guess=${BASH_REMATCH[1]}
    if [[ $guess == "$total" ]]; then
        echo "Congratulations! You guessed correctly!"
        break
    elif (( ${#guess} > ${#total} )); then
        echo "Too high! Try again."
    elif (( guess < total )); then
        echo "Too low! Try again."
    else
        echo "Too high! Try again."
    fi
done
