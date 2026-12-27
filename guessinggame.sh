#!/usr/bin/env bash

function get_file_count {
    local count
    count=$(ls -1 | wc -l)
    echo "$count"
}

function play_game {
    local correct_count
    correct_count=$(get_file_count)
    local guess=""

    echo "Welcome to the Guessing Game!"
    echo "How many files are in the current directory?"

    while true; do
        read -p "Enter your guess: " guess

        if [[ "$guess" -eq "$correct_count" ]]; then
            echo "Congratulations! You guessed the correct number of files ($correct_count)."
            break
        elif [[ "$guess" -lt "$correct_count" ]]; then
            echo "Your guess is too low. Try again."
        else
            echo "Your guess is too high. Try again."
        fi
    done
}

play_game
