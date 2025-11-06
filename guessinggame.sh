#!/bin/bash

# Function to count number of files in current directory
function file_count {
  echo $(ls -1 | wc -l)
}

# Get the actual number of files
correct=$(file_count)

echo "Welcome to the Guessing Game!"
echo "Can you guess how many files are in the current directory?"

# Loop until the user guesses correctly
while true
do
  read -p "Enter your guess: " guess

  # Check if input is a number
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number."
    continue
  fi

  if [[ $guess -lt $correct ]]; then
    echo "Too low! Try again."
  elif [[ $guess -gt $correct ]]; then
    echo "Too high! Try again."
  else
    echo "🎉 Congratulations! You guessed it right!"
    echo "There are $correct files in the current directory."
    break
  fi
done
