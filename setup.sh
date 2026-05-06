#!/bin/bash

# Product Review Classification System - Linux/Mac Setup Script

echo ""
echo "====================================="
echo "AI Product Review Classifier Setup"
echo "====================================="
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed"
    echo "Please install Python 3.8+ from https://www.python.org/"
    exit 1
fi

echo "[1/4] Python found!"
python3 --version

# Install dependencies
echo ""
echo "[2/4] Installing dependencies..."
pip3 install -r requirements.txt
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install dependencies"
    exit 1
fi

# Train model
echo ""
echo "[3/4] Training ML Model..."
cd model
python3 train_model.py
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to train model"
    cd ..
    exit 1
fi
cd ..

echo ""
echo "[4/4] Setup Complete!"
echo ""
echo "====================================="
echo "SETUP SUCCESSFUL!"
echo "====================================="
echo ""
echo "Next steps:"
echo ""
echo "1. Open Terminal 1:"
echo "   python3 backend/app.py"
echo ""
echo "2. Open Terminal 2:"
echo "   cd frontend"
echo "   python3 -m http.server 8000"
echo ""
echo "3. Open browser:"
echo "   http://localhost:8000"
echo ""
echo "====================================="
echo ""
