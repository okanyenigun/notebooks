#!/bin/bash

# Script to recreate the Python virtual environment

# Get the project root directory (parent of scripts folder)
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# Path to the venv directory
VENV_PATH="$PROJECT_ROOT/venv"

echo "Removing existing virtual environment at $VENV_PATH..."
if [ -d "$VENV_PATH" ]; then
    rm -rf "$VENV_PATH"
    echo "Virtual environment removed."
else
    echo "No existing virtual environment found."
fi

echo "Creating new virtual environment..."
python3 -m venv "$VENV_PATH"

if [ $? -eq 0 ]; then
    echo "Virtual environment created successfully at $VENV_PATH"
    echo "To activate, run: source $VENV_PATH/bin/activate"
else
    echo "Failed to create virtual environment."
    exit 1
fi
