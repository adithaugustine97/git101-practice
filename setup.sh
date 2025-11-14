#!/bin/bash

# Local Environment Setup Script for PostgreSQL and Dependencies
# This script helps set up the development environment

set -e

echo "=========================================="
echo "Git101 Practice - Environment Setup"
echo "=========================================="
echo ""

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check for Docker
echo "Checking for Docker..."
if ! command_exists docker; then
    echo "❌ Docker is not installed."
    echo "Please install Docker from: https://docs.docker.com/get-docker/"
    exit 1
fi
echo "✅ Docker is installed"

# Check for Docker Compose
echo "Checking for Docker Compose..."
if ! command_exists docker-compose && ! docker compose version >/dev/null 2>&1; then
    echo "❌ Docker Compose is not installed."
    echo "Please install Docker Compose from: https://docs.docker.com/compose/install/"
    exit 1
fi
echo "✅ Docker Compose is installed"

# Create .env file from example if it doesn't exist
echo ""
echo "Setting up environment variables..."
if [ ! -f .env ]; then
    cp .env.example .env
    echo "✅ Created .env file from .env.example"
    echo "⚠️  Please update .env file with your configuration if needed"
else
    echo "ℹ️  .env file already exists"
fi

# Check for Python (optional)
echo ""
echo "Checking for Python..."
if command_exists python3; then
    echo "✅ Python3 is installed ($(python3 --version))"
    
    # Check if requirements.txt exists and install dependencies
    if [ -f requirements.txt ]; then
        echo ""
        read -p "Install Python dependencies? (y/n) " -n 1 -r
        echo ""
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            if command_exists pip3; then
                pip3 install -r requirements.txt
                echo "✅ Python dependencies installed"
            else
                echo "⚠️  pip3 not found. Please install Python dependencies manually:"
                echo "   pip3 install -r requirements.txt"
            fi
        fi
    fi
else
    echo "ℹ️  Python3 is not installed (optional for Python projects)"
fi

# Check for Node.js (optional)
echo ""
echo "Checking for Node.js..."
if command_exists node; then
    echo "✅ Node.js is installed ($(node --version))"
    
    # Check if package.json exists and install dependencies
    if [ -f package.json ]; then
        echo ""
        read -p "Install Node.js dependencies? (y/n) " -n 1 -r
        echo ""
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            if command_exists npm; then
                npm install
                echo "✅ Node.js dependencies installed"
            else
                echo "⚠️  npm not found"
            fi
        fi
    fi
else
    echo "ℹ️  Node.js is not installed (optional for Node.js projects)"
fi

# Start PostgreSQL with Docker Compose
echo ""
echo "=========================================="
echo "Starting PostgreSQL..."
echo "=========================================="
if command_exists docker-compose; then
    docker-compose up -d
else
    docker compose up -d
fi

echo ""
echo "Waiting for PostgreSQL to be ready..."
sleep 5

# Check if PostgreSQL is running
if command_exists docker; then
    if docker ps | grep -q git101-postgres; then
        echo "✅ PostgreSQL is running!"
        echo ""
        echo "=========================================="
        echo "Setup Complete! 🎉"
        echo "=========================================="
        echo ""
        echo "PostgreSQL Connection Details:"
        echo "  Host: localhost"
        echo "  Port: 5432"
        echo "  Database: git101_db"
        echo "  User: postgres"
        echo "  Password: postgres"
        echo ""
        echo "Useful Commands:"
        echo "  - Start database:  docker-compose up -d"
        echo "  - Stop database:   docker-compose down"
        echo "  - View logs:       docker-compose logs -f"
        echo "  - Reset database:  docker-compose down -v && docker-compose up -d"
        echo ""
        echo "With npm scripts (if Node.js is installed):"
        echo "  - npm run db:up"
        echo "  - npm run db:down"
        echo "  - npm run db:logs"
        echo "  - npm run db:reset"
        echo ""
    else
        echo "⚠️  PostgreSQL container may not be running properly"
        echo "Check logs with: docker-compose logs"
    fi
fi
