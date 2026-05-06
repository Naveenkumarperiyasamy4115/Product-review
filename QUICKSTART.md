# 🚀 Quick Start Guide

**Get the AI Review Classifier running in 5 minutes!**

---

## 📋 Pre-requisites
- Python 3.8+ installed
- pip available
- Modern web browser

---

## ⚡ Quick Steps

### 1️⃣ Install Dependencies (1 minute)
```bash
cd e:\DL_project
pip install -r requirements.txt
```

### 2️⃣ Train the ML Model (30 seconds)
```bash
cd model
python train_model.py
cd ..
```
✅ Creates `model.pkl` and `vectorizer.pkl`

### 3️⃣ Start Flask Backend (Terminal 1)
```bash
python backend/app.py
```
✅ Server runs on http://127.0.0.1:5000

### 4️⃣ Open Frontend (Terminal 2)
**Option A - Direct:**
- Navigate to `frontend/` folder
- Double-click `index.html`

**Option B - HTTP Server:**
```bash
cd frontend
python -m http.server 8000
```
Then open: http://localhost:8000

---

## 🎮 Ready to Use!

✅ Enter a product review
✅ Click "Analyze Review"
✅ See sentiment results instantly!

---

## 🧪 Test Examples

**Try these:**
1. "This product is amazing! Best purchase ever." → 😊 Positive
2. "Terrible quality, waste of money." → 😡 Negative
3. "It's okay, nothing special." → 😐 Neutral

---

## 📊 What You Get

```
✨ Beautiful Animated UI
📊 Real-time Sentiment Analysis
🤖 Machine Learning Predictions
📈 Confidence Scores
📋 Probability Breakdown
```

---

## 🆘 Quick Troubleshooting

| Issue | Fix |
|-------|-----|
| "Cannot connect to server" | Run `python backend/app.py` first |
| "Model not loaded" | Run `python model/train_model.py` |
| "Blank page" | Try opening index.html with HTTP server |
| "Port already in use" | Change port in app.py or close other apps |

---

## 📚 Full Documentation
See `README.md` for complete setup, API docs, and troubleshooting.

---

**Enjoy! 🎉**
