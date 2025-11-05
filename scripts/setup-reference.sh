#!/bin/bash

# setup-reference.sh
# Downloads the LandSandBoat codebase into the reference/ directory
# This provides the complete source code for AI reference

set -e

REPO_URL="https://github.com/LandSandBoat/server.git"
REFERENCE_DIR="reference"

echo "Setting up LandSandBoat reference codebase..."

if [ -d "$REFERENCE_DIR/.git" ]; then
    echo "Reference directory exists. Pulling latest changes..."
    cd "$REFERENCE_DIR"
    git pull
    cd ..
    echo "✓ Reference codebase updated successfully!"
else
    if [ -d "$REFERENCE_DIR" ]; then
        echo "Warning: reference/ directory exists but is not a git repository."
        echo "Please remove it manually and run this script again."
        exit 1
    fi

    echo "Cloning LandSandBoat repository..."
    git clone "$REPO_URL" "$REFERENCE_DIR"
    echo "✓ Reference codebase cloned successfully!"
fi

echo ""
echo "LandSandBoat codebase is ready in the reference/ directory."
echo "This directory is gitignored and will not be committed to this skill."
echo ""
echo "The reference codebase provides:"
echo "  - Complete C++20 source code (~26% of codebase)"
echo "  - All 297 zone Lua scripts (~63% of codebase)"
echo "  - 126+ SQL schema files"
echo "  - Python development tools"
echo "  - Configuration examples"
