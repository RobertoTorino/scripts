#!/bin/sh
# Build Go App for AWS Lambda
# un-comment set -x for debug
# set -x
set -e

echo "🚀 Starting the build process for Go Lambda function."

# Check if main.go exists
if [ ! -f main.go ]; then
    echo "❌ main.go not found. Please ensure the file exists in the current directory. Exiting."
    exit 1
fi

# Clean up previous build artifacts
echo "🧹 Cleaning up previous build artifacts..."
rm -f bootstrap bootstrap.zip

# Ensure dependencies are up-to-date
echo "📦 Updating dependencies..."
go get -u ./... || { echo "❌ Failed to update dependencies. Exiting."; exit 1; }
go mod tidy || { echo "❌ Failed to clean up the environment. Exiting."; exit 1; }

# Build the Go executable
echo "🔨 Building Go executable..."
GOOS=linux GOARCH=amd64 go build -o bootstrap main.go || { echo "❌ Failed to build the executable. Exiting."; exit 1; }

# Ensure the bootstrap file is executable
chmod +x bootstrap

# Package the executable
echo "📦 Creating deployment package..."
zip --junk-paths bootstrap.zip bootstrap || { echo "❌ Failed to zip the bootstrap file. Exiting."; exit 1; }

echo "✅ Build completed successfully! Your deployment package is ready: bootstrap.zip"
