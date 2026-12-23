
#!/bin/bash

# Function to count files
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

# Get the correct number of files
correct_number=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

guess=0

# Repeat until the correct answer
while [ "$guess" -ne "$correct_number" ]
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$correct_number" ]
    then
        echo "Your guess is too low. Try again!"
    elif [ "$guess" -gt "$correct_number" ]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed the correct number!"
    fi
done

echo "Game over. Thank you for playing!"
