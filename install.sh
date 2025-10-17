#!/bin/bash

# Install/Uninstall script for spa-serve

BINARY_NAME="spa-serve"
DIST_DIR="dist"
LOCAL_BIN="$HOME/.local/bin"
GLOBAL_BIN="/usr/local/bin"

# Function to show usage
show_usage() {
    echo "Usage: $0 [OPTIONS]"
    echo "Options:"
    echo "  -g    Install globally to /usr/local/bin (requires sudo)"
    echo "  -u    Uninstall the binary"
    echo "  -h    Show this help message"
    echo ""
    echo "Default: Install to ~/.local/bin"
}

# Function to install binary
install_binary() {
    local install_dir="$1"
    local needs_sudo="$2"
    
    # Check if binary exists
    if [ ! -f "$DIST_DIR/$BINARY_NAME" ]; then
        echo "❌ Binary not found at $DIST_DIR/$BINARY_NAME"
        echo "   Run 'make build' first"
        exit 1
    fi
    
    # Create directory if it doesn't exist
    if [ "$needs_sudo" = true ]; then
        sudo mkdir -p "$install_dir"
    else
        mkdir -p "$install_dir"
    fi
    
    # Copy binary
    if [ "$needs_sudo" = true ]; then
        sudo cp "$DIST_DIR/$BINARY_NAME" "$install_dir/"
        sudo chmod +x "$install_dir/$BINARY_NAME"
    else
        cp "$DIST_DIR/$BINARY_NAME" "$install_dir/"
        chmod +x "$install_dir/$BINARY_NAME"
    fi
    
    echo "✅ Installed $BINARY_NAME to $install_dir/"
    
    # Check if directory is in PATH
    if [[ ":$PATH:" != *":$install_dir:"* ]]; then
        echo "⚠️  Warning: $install_dir is not in your PATH"
        if [ "$install_dir" = "$LOCAL_BIN" ]; then
            echo "   Add this to your shell profile (.bashrc, .zshrc, etc.):"
            echo "   export PATH=\"\$HOME/.local/bin:\$PATH\""
        fi
    fi
}

# Function to uninstall binary
uninstall_binary() {
    local removed=false
    
    # Check local bin
    if [ -f "$LOCAL_BIN/$BINARY_NAME" ]; then
        rm "$LOCAL_BIN/$BINARY_NAME"
        echo "✅ Removed $BINARY_NAME from $LOCAL_BIN/"
        removed=true
    fi
    
    # Check global bin
    if [ -f "$GLOBAL_BIN/$BINARY_NAME" ]; then
        sudo rm "$GLOBAL_BIN/$BINARY_NAME"
        echo "✅ Removed $BINARY_NAME from $GLOBAL_BIN/"
        removed=true
    fi
    
    if [ "$removed" = false ]; then
        echo "❌ $BINARY_NAME not found in $LOCAL_BIN/ or $GLOBAL_BIN/"
        exit 1
    fi
}

# Parse command line arguments
GLOBAL=false
UNINSTALL=false

while getopts "guh" opt; do
    case $opt in
        g)
            GLOBAL=true
            ;;
        u)
            UNINSTALL=true
            ;;
        h)
            show_usage
            exit 0
            ;;
        \?)
            echo "Invalid option: -$OPTARG" >&2
            show_usage
            exit 1
            ;;
    esac
done

# Main logic
if [ "$UNINSTALL" = true ]; then
    uninstall_binary
else
    if [ "$GLOBAL" = true ]; then
        install_binary "$GLOBAL_BIN" true
    else
        install_binary "$LOCAL_BIN" false
    fi
fi