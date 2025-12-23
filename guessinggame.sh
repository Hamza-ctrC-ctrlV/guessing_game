#!/usr/bin/env bash
count_files() {
    ls -1 | wc -l
}

file_count=$(count_files)
guess=-1

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $file_count ]]
do
    read -p "Enter your guess: " guess

    if [[ $guess -lt $file_count ]]; then
        echo "Your guess is too low. Try again."
    elif [[ $guess -gt $file_count ]]; then
        echo "Your guess is too high. Try again."
    else
        echo "You guessed the correct number of files!"
    fi
done
