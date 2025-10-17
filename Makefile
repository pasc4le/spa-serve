# Makefile for spa-serve

BINARY_NAME=spa-serve
DIST_DIR=dist
MAIN_PATH=main.go
GO_MODULE=github.com/pasc4le/spa-serve

.PHONY: build clean exec install uninstall help

# Default target
all: build

# Build the binary and place it in dist/
build:
	@echo "Building $(BINARY_NAME)..."
	@mkdir -p $(DIST_DIR)
	@go build -o $(DIST_DIR)/$(BINARY_NAME) $(MAIN_PATH)
	@echo "✅ Binary built successfully: $(DIST_DIR)/$(BINARY_NAME)"

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	@rm -rf $(DIST_DIR)
	@echo "✅ Cleaned $(DIST_DIR)/ directory"

# Execute the binary from dist/
exec: build
	@echo "Executing $(BINARY_NAME)..."
	@./$(DIST_DIR)/$(BINARY_NAME)

# Install to local or global bin directory
install: build
	@./install.sh

# Uninstall from bin directories
uninstall:
	@./install.sh -u

# Show help
help:
	@echo "Available targets:"
	@echo "  build     - Build the binary to $(DIST_DIR)/"
	@echo "  clean     - Remove build artifacts"
	@echo "  exec      - Build and execute the binary"
	@echo "  install   - Install binary to ~/.local/bin (use -g for /usr/local/bin)"
	@echo "  uninstall - Remove installed binary"
	@echo "  help      - Show this help message"