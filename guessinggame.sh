#!/usr/bin/env bash
# File: guessinggame.sh

function count_files {
    echo $(ls -1 | wc -l)
}

correct=$(count_files)
guess=-1

echo "How many files are in the current directory?"

while [[ $guess -ne $correct ]]
do
    read -p "Enter your guess: " guess

    if [[ $guess -lt $correct ]]
    then
        echo "Your guess is too low. Try again."
    elif [[ $guess -gt $correct ]]
    then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! You guessed the correct number of files."
    fi
done
