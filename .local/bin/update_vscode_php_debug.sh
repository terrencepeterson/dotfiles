#!/bin/bash
# Define the repository directory (adjust if necessary)
REPO_DIR="$HOME/vscode-php-debug"

# Check if the repository directory exists; if not, clone it
if [ ! -d "$REPO_DIR" ]; then
    echo "Repository directory not found at $REPO_DIR. Cloning repository..."
    git clone https://github.com/xdebug/vscode-php-debug.git "$REPO_DIR"
fi

# Change to the repository directory
cd "$REPO_DIR" || { echo "Failed to change directory to $REPO_DIR"; exit 1; }

# Pull the latest changes from the remote repository
echo "Pulling latest changes..."
git pull origin master

# Install or update npm dependencies
echo "Installing npm dependencies..."
npm install

# Build the project
echo "Building project..."
npm run build

echo "Update complete!"

