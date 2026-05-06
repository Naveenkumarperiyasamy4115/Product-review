# 🎯 AI Product Review Classification System

A beautiful, modern web application that uses Machine Learning and NLP to classify product reviews into **Positive**, **Negative**, or **Neutral** sentiments with an animated, glassmorphic UI.

---

## 🌟 Features

✨ **Beautiful Animated UI**
- Dark gradient background with animated gradient orbs
- Glassmorphism design with smooth transitions
- Animated particle effects in the background
- Smooth hover effects and button animations
- Loading spinner with fade-in result animations
- Fully responsive (mobile + desktop)

🤖 **Machine Learning**
- TF-IDF vectorization for text preprocessing
- Logistic Regression classifier
- Real-time sentiment prediction
- Confidence scores and probability breakdown
- No database required - pure ML prediction

🚀 **Real-time Predictions**
- Instant analysis without page reload
- Live character counter
- Keyboard shortcuts (Ctrl+Enter to analyze)
- Copy results to clipboard
- Error handling and user feedback

---

## 📁 Project Structure

```
DL_project/
├── frontend/
│   ├── index.html          # Main HTML file
│   ├── style.css           # Animated styles (glassmorphism + animations)
│   ├── script.js           # Frontend logic & API calls
│   └── particles.js        # Animated particles background
├── backend/
│   └── app.py              # Flask API server
├── model/
│   ├── sample_data.py      # Sample training dataset
│   ├── train_model.py      # Model training script
│   ├── model.pkl           # Trained model (auto-generated)
│   └── vectorizer.pkl      # TF-IDF vectorizer (auto-generated)
├── requirements.txt        # Python dependencies
└── README.md               # This file
```

---

## 🛠️ Installation & Setup

### Prerequisites

- **Python 3.8+** installed
- **pip** (Python package manager)
- **Modern web browser** (Chrome, Firefox, Safari, Edge)

### Step 1: Clone/Download Project

```bash
cd e:\DL_project
```

### Step 2: Install Python Dependencies

```bash
pip install -r requirements.txt
```

**Installed packages:**
- `flask` - Web framework for API
- `flask-cors` - Enable CORS for frontend requests
- `scikit-learn` - Machine learning library
- `numpy` - Numerical computing

### Step 3: Train the Machine Learning Model

Navigate to the model directory and train the sentiment classifier:

```bash
cd model
python train_model.py
```

**What happens:**
- Reads sample reviews from `sample_data.py` (60 training samples)
- Creates TF-IDF vectorizer (converts text to numbers)
- Trains Logistic Regression classifier
- Saves model as `model.pkl` (~1 MB)
- Saves vectorizer as `vectorizer.pkl`
- Tests model with sample reviews
- Shows accuracy metrics

**Expected output:**
```
📊 Starting model training...
📚 Total reviews in dataset: 60
✅ Positive reviews: 20
❌ Negative reviews: 20
😐 Neutral reviews: 20

⚙️ Creating ML pipeline...
🚀 Training model...
✨ Model accuracy on training data: 100.00%

💾 Saving model to model.pkl...
✅ Model saved successfully!
...
🎉 Model training complete!
```

### Step 4: Start Flask Backend Server

From the project root directory:

```bash
python backend/app.py
```

**Expected output:**
```
✅ Model loaded successfully!
Starting Flask server...
 * Running on http://127.0.0.1:5000
 * Press CTRL+C to quit
```

**Keep this terminal running!** The API must be active for the frontend to work.

### Step 5: Open Frontend in Browser

**Option A: Simple way**
- Navigate to `frontend/` folder
- Double-click `index.html`
- Opens in your default browser

**Option B: Using Python HTTP Server (Better)**
Open a NEW terminal (keep backend running in first terminal):

```bash
cd frontend
python -m http.server 8000
```

Then open: **http://localhost:8000**

---

## 🎮 How to Use

1. **Enter a review** in the textarea
   - Example: "This product is absolutely amazing! Best purchase ever."

2. **Click "Analyze Review"** button or press **Ctrl+Enter**

3. **See results instantly:**
   - Emoji indicator (😊 😐 😡)
   - Sentiment classification (Positive/Negative/Neutral)
   - Confidence score percentage
   - Probability breakdown for all sentiments
   - Your analyzed review

4. **Additional options:**
   - 📋 **Copy Result** - Copy sentiment analysis to clipboard
   - 🔄 **Analyze Another** - Reset form for new review

---

## 🎨 UI Design Highlights

### Glassmorphism Design
- Semi-transparent frosted glass effect
- Blur background effect
- Subtle borders and shadows

### Animations & Effects
```
✨ Animated Elements:
├── Gradient orbs floating in background
├── Particle effects with pulse animation
├── Smooth card transitions
├── Button hover glow effects
├── Progress bar animations
├── Number counter animations
├── Emoji pop-in effect
├── Loading spinner with text pulse
└── Fade-in/slide animations on results
```

### Color Scheme
```
🎨 Theme: Dark Mode with Neon Accents
├── Primary: Purple (#7c3aed)
├── Secondary: Cyan (#06b6d4)
├── Success: Green (#10b981) - Positive sentiment
├── Warning: Amber (#f59e0b) - Neutral sentiment
├── Danger: Red (#ef4444) - Negative sentiment
└── Background: Dark navy (#0f172a) with gradients
```

### Responsive Design
- ✅ Desktop (1920px and above)
- ✅ Laptop (1024px - 1920px)
- ✅ Tablet (768px - 1024px)
- ✅ Mobile (320px - 768px)

---

## 🧠 Machine Learning Model Details

### Algorithm: Logistic Regression with TF-IDF

**Text Preprocessing:**
- Lowercase conversion
- English stopwords removal (the, is, a, etc.)
- TF-IDF vectorization (Term Frequency-Inverse Document Frequency)
- N-grams: unigrams + bigrams (single words + word pairs)
- Max features: 1000

**Model Configuration:**
- Algorithm: Logistic Regression
- Max iterations: 200
- Random state: 42 (for reproducibility)
- Regularization strength (C): 1.0

**Training Data:**
- 60 sample product reviews
- 20 Positive reviews
- 20 Negative reviews
- 20 Neutral reviews

**Expected Accuracy:**
- ~100% on training data (since dataset is small and specific)
- Real-world accuracy depends on review variety

---

## 📊 API Endpoints

### `GET /` - Home
Returns API information and available endpoints.

**Response:**
```json
{
  "message": "Product Review Classification API",
  "version": "1.0",
  "endpoints": {
    "predict": "/predict (POST)",
    "health": "/health (GET)"
  }
}
```

### `GET /health` - Health Check
Verifies if the API and model are ready.

**Response:**
```json
{
  "status": "healthy",
  "model_loaded": true
}
```

### `POST /predict` - Predict Sentiment
Analyzes a review and returns sentiment classification.

**Request:**
```json
{
  "review": "This product is absolutely amazing!"
}
```

**Response:**
```json
{
  "success": true,
  "review": "This product is absolutely amazing!",
  "sentiment": "Positive",
  "confidence": 0.9542,
  "confidence_percentage": 95.42,
  "probabilities": {
    "Positive": 0.9542,
    "Negative": 0.0205,
    "Neutral": 0.0253
  }
}
```

---

## 🐛 Troubleshooting

### Problem: "Cannot connect to the server"
**Solution:**
1. Make sure Flask backend is running: `python backend/app.py`
2. Check that it's running on `http://127.0.0.1:5000`
3. Try accessing `http://127.0.0.1:5000/health` in browser

### Problem: "Model not loaded"
**Solution:**
1. Train the model: `python model/train_model.py`
2. Verify `model.pkl` exists in `model/` folder
3. Restart Flask server

### Problem: API returns "Failed to fetch"
**Solution:**
1. Check CORS is enabled (it is in app.py)
2. Verify backend and frontend are on different ports
3. Use Firefox or Safari (if Chrome blocks due to CORS)

### Problem: Frontend shows blank page
**Solution:**
1. Check browser console (F12 → Console tab)
2. Clear browser cache (Ctrl+Shift+Delete)
3. Try opening `index.html` directly or via HTTP server
4. Verify all JS files are in `frontend/` folder

### Problem: Model accuracy too low
**Solution:**
1. Add more diverse training samples to `sample_data.py`
2. Adjust preprocessing parameters in `train_model.py`
3. Try different algorithms (Naive Bayes, SVM, etc.)
4. Retrain: `python model/train_model.py`

---

## 📈 Extending the Project

### Add More Training Data
Edit `model/sample_data.py`:
```python
expanded_reviews = [
    ("Your positive review here", "Positive"),
    ("Your negative review here", "Negative"),
    ("Your neutral review here", "Neutral"),
    # Add more...
]
```

Then retrain: `python model/train_model.py`

### Improve Model Accuracy
Try different algorithms in `train_model.py`:
```python
# Instead of LogisticRegression, try:
from sklearn.naive_bayes import MultinomialNB
from sklearn.svm import LinearSVC
from sklearn.ensemble import RandomForestClassifier
```

### Add Database Support
Extend `app.py` to save predictions:
```python
# Add SQLAlchemy, MongoDB, or PostgreSQL integration
```

### Add More Features
- User authentication
- Review history
- Export results as PDF
- Multiple language support
- Aspect-based sentiment analysis

---

## 🚀 Deployment

### Local Network Access
Make Flask accessible from other devices:

```bash
python backend/app.py --host 0.0.0.0 --port 5000
```

Then access from: `http://<your-ip>:5000`

### Deploy to Cloud
- **Heroku:** `pip install gunicorn` → Deploy with Procfile
- **AWS/Google Cloud:** Containerize with Docker
- **Netlify/Vercel:** Deploy frontend as static site
- **Render/Railway:** Simple Flask deployment

---

## 📝 Sample Reviews for Testing

**Positive Reviews:**
- "This product is amazing! Best purchase ever."
- "Excellent quality and fast delivery!"
- "I'm so satisfied with this product. Highly recommended!"
- "Perfect! Works exactly as described."
- "Absolutely love it! Worth every penny."

**Negative Reviews:**
- "Terrible quality, very disappointed."
- "Broke after one week. Total waste of money."
- "Worst product I've ever bought."
- "Doesn't work as advertised. Returning it."
- "Poor quality and bad customer service."

**Neutral Reviews:**
- "It's okay, nothing special."
- "Average product for the price."
- "Does what it's supposed to do."
- "Not bad, but seen better elsewhere."
- "Decent product, decent service."

---

## 📚 Technologies Used

| Component | Technology | Purpose |
|-----------|-----------|---------|
| Frontend | HTML5, CSS3, JavaScript | Beautiful UI & Interactions |
| Backend | Flask, Python | REST API |
| ML/NLP | scikit-learn | Classification model |
| Vectorization | TF-IDF | Text processing |
| Styling | CSS Animations | Glassmorphism & Effects |
| Browser API | Fetch API | Frontend-Backend communication |

---

## 📄 License

This project is open source and available for educational purposes.

---

## 💡 Tips & Tricks

1. **Fast Testing**: Use sample reviews (provided above) for quick testing
2. **Keyboard Shortcut**: Press `Ctrl+Enter` to analyze (doesn't require button click)
3. **Mobile Friendly**: All UI elements are touch-friendly and responsive
4. **No Internet Required**: Everything runs locally (no external APIs)
5. **Export Results**: Use copy button to save analysis to text file

---

## 🎓 Learning Outcomes

This project demonstrates:
- ✅ Full-stack web development (frontend + backend)
- ✅ Machine Learning implementation with scikit-learn
- ✅ NLP preprocessing techniques
- ✅ REST API design with Flask
- ✅ Frontend-backend communication via API
- ✅ Modern CSS design (glassmorphism, animations)
- ✅ Responsive web design
- ✅ Error handling & user feedback

---

## 📞 Support

If you encounter issues:
1. Check the **Troubleshooting** section above
2. Review the **API Endpoints** documentation
3. Check browser console (F12) for errors
4. Verify all files exist in correct folders
5. Ensure ports 5000 and 8000 are available

---

## 🎉 Happy Analyzing!

Enjoy using the **AI Product Review Classification System**! 

Make the terminal magical with:
```bash
echo "🚀 Product Review Classifier is ready to analyze your reviews!"
```

---

**Created with ❤️ | Powered by ML & NLP**
