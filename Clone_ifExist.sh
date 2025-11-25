#!/bin/bash

clone_if_not_exists() {
    local REPO_URL="$1"  # Accepts the GitHub repo URL

    # Validate input
    if [ -z "$REPO_URL" ]; then
        echo "❌ Error: Repository URL not provided."
        echo "Usage: clone_if_not_exists <repo_url>"
        exit 1
    fi

    # Extract folder name from repo URL (e.g., repo.git → repo)
    local FOLDER_NAME=$(basename "$REPO_URL" .git)

    # Check if the folder exists already
    if [ -d "$FOLDER_NAME" ]; then
        echo "📁 The folder '$FOLDER_NAME' already exists. Skipping clone."
    else
        echo "🔄 Cloning '$REPO_URL' into '$FOLDER_NAME'..."
        git clone "$REPO_URL" || {
            echo "❌ Failed to clone repository."
            exit 1
        }
        echo "✅ Clone completed."
    fi
}
REPO_NAME="$1"
clone_if_not_exists $REPO_NAME