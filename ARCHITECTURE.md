# 🏗️ System Architecture & Flow Diagram

## System Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                          PRODUCT REVIEW CLASSIFIER                   │
│                         (No Database Required)                        │
└─────────────────────────────────────────────────────────────────────┘

┌──────────────────────────────────────────────────────────────────┐
│                          BROWSER (Frontend)                       │
│  ┌─────────────────────────────────────────────────────────────┐ │
│  │                    Beautiful Animated UI                     │ │
│  │                  (Glassmorphism Design)                      │ │
│  ├─────────────────────────────────────────────────────────────┤ │
│  │ • Gradient background (Purple/Blue/Cyan)                    │ │
│  │ • Animated floating orbs                                    │ │
│  │ • Particle effects                                          │ │
│  │ • Input textarea with character counter                     │ │
│  │ • Animated analysis button                                  │ │
│  │ • Result display with emojis (😊 😐 😡)                    │ │
│  │ • Confidence progress bar                                   │ │
│  │ • Probability breakdown                                     │ │
│  │ • Copy & Analyze buttons                                    │ │
│  └─────────────────────────────────────────────────────────────┘ │
│                                                                    │
│  Files:                                                           │
│  • index.html → Structure & Layout                              │
│  • style.css → Animations & Styling                             │
│  • script.js → Form handling & API calls                        │
│  • particles.js → Background animation                          │
└──────────────────────────────────────────────────────────────────┘
                              │
                              │ HTTP POST /predict
                              │ (JSON: review text)
                              │
                              ▼
┌──────────────────────────────────────────────────────────────────┐
│                    Flask REST API (Backend)                       │
│                   (app.py - Port 5000)                           │
│  ┌─────────────────────────────────────────────────────────────┐ │
│  │  POST /predict                                               │ │
│  │  ├─ Receives review text                                    │ │
│  │  ├─ Validates input                                         │ │
│  │  ├─ Loads ML pipeline from memory                           │ │
│  │  ├─ Passes text through TF-IDF vectorizer                   │ │
│  │  ├─ Runs Logistic Regression classifier                     │ │
│  │  ├─ Gets prediction probabilities                           │ │
│  │  ├─ Formats response (sentiment + confidence)               │ │
│  │  └─ Returns JSON response                                   │ │
│  ├─────────────────────────────────────────────────────────────┤ │
│  │  GET /health                                                 │ │
│  │  ├─ Checks if model is loaded                               │ │
│  │  └─ Returns status                                          │ │
│  ├─────────────────────────────────────────────────────────────┤ │
│  │  GET /                                                       │ │
│  │  └─ API info & endpoints                                    │ │
│  └─────────────────────────────────────────────────────────────┘ │
│                                                                    │
│  CORS Enabled: Allows requests from frontend                     │
└──────────────────────────────────────────────────────────────────┘
                              │
                              │ Uses loaded ML model
                              │
                              ▼
┌──────────────────────────────────────────────────────────────────┐
│                  Machine Learning Model (RAM)                     │
│  ┌─────────────────────────────────────────────────────────────┐ │
│  │              TF-IDF Vectorizer                               │ │
│  │  ┌─────────────────────────────────────────────────────────┐ │
│  │  │ Text Processing:                                        │ │
│  │  │ 1. Lowercase text                                       │ │
│  │  │ 2. Remove English stopwords (the, is, a, etc.)          │ │
│  │  │ 3. Convert to numbers using TF-IDF                      │ │
│  │  │ 4. Unigrams + Bigrams (single + word pairs)            │ │
│  │  │ 5. Output: 1000-dimensional vector                      │ │
│  │  └─────────────────────────────────────────────────────────┘ │
│  │                                │                               │
│  │                                ▼                               │
│  │              Logistic Regression Classifier                   │
│  │  ┌─────────────────────────────────────────────────────────┐ │
│  │  │ Classification:                                         │ │
│  │  │ • Takes 1000-dimensional vector                         │ │
│  │  │ • Computes probability for each class:                  │ │
│  │  │   - P(Positive)                                         │ │
│  │  │   - P(Negative)                                         │ │
│  │  │   - P(Neutral)                                          │ │
│  │  │ • Returns highest probability as sentiment              │ │
│  │  │ • Also returns confidence score                         │ │
│  │  └─────────────────────────────────────────────────────────┘ │
│  │                                │                               │
│  │                                ▼                               │
│  │                    Prediction Output                          │
│  │         {sentiment, confidence, probabilities}                │
│  └─────────────────────────────────────────────────────────────┘ │
│                                                                    │
│  Loaded from: model.pkl (1MB, in-memory cache)                   │
│  Created by: train_model.py                                       │
│  Training data: 60 reviews (sample_data.py)                       │
└──────────────────────────────────────────────────────────────────┘
                              │
                              │ JSON Response
                              │ {sentiment, confidence, probs}
                              │
                              ▼
┌──────────────────────────────────────────────────────────────────┐
│                      Frontend Processing                          │
│  ┌─────────────────────────────────────────────────────────────┐ │
│  │ • Parse JSON response                                        │ │
│  │ • Extract sentiment & confidence                             │ │
│  │ • Animate result display                                     │ │
│  │ • Fill progress bars                                         │ │
│  │ • Show emojis (😊 for Positive, 😡 for Negative, 😐 for N)  │ │
│  │ • Display confidence percentage                              │ │
│  │ • Show probability breakdown chart                           │ │
│  │ • Display reviewed text                                      │ │
│  └─────────────────────────────────────────────────────────────┘ │
│                              │                                     │
│                              ▼                                     │
│                    User Sees Result! ✨                           │
│                                                                    │
│  Can:                                                             │
│  • View sentiment classification                                 │
│  • See confidence score & probabilities                          │
│  • Copy result to clipboard                                      │
│  • Analyze another review                                        │
└──────────────────────────────────────────────────────────────────┘
```

---

## Data Flow - Step by Step

### 1️⃣ User Input
```
User Types: "This product is amazing!"
↓
Frontend validates:
├─ Not empty? ✓
├─ At least 5 chars? ✓
└─ Max 500 chars? ✓
```

### 2️⃣ API Request
```
JavaScript sends POST to:
http://127.0.0.1:5000/predict

Headers:
├─ Content-Type: application/json
└─ Body: {"review": "This product is amazing!"}
```

### 3️⃣ Backend Processing
```
Flask app.py receives:
├─ Extracts review text
├─ Sanitizes input
├─ Loads model from RAM (model.pkl)
└─ Calls model.predict()
```

### 4️⃣ Text Vectorization
```
TF-IDF Vectorizer:
├─ Input: "This product is amazing!"
├─ Lowercase: "this product is amazing!"
├─ Remove stopwords: "product amazing"
├─ Create TF-IDF vector: [0.0, 0.45, 0.89, ...]
└─ Output: 1000-dimensional vector
```

### 5️⃣ Classification
```
Logistic Regression:
├─ Input: 1000-dim vector
├─ Apply learned weights
├─ Calculate probabilities:
│  ├─ P(Positive) = 0.95
│  ├─ P(Negative) = 0.03
│  └─ P(Neutral) = 0.02
└─ Sentiment = argmax = Positive
```

### 6️⃣ Response
```
JSON Response:
{
  "success": true,
  "review": "This product is amazing!",
  "sentiment": "Positive",
  "confidence": 0.95,
  "confidence_percentage": 95,
  "probabilities": {
    "Positive": 0.95,
    "Negative": 0.03,
    "Neutral": 0.02
  }
}
```

### 7️⃣ Frontend Display
```
Animated Display:
├─ Show emoji: 😊
├─ Show sentiment: "Positive"
├─ Animate confidence bar to 95%
├─ Animate probability breakdown
│  ├─ Green bar for Positive (95%)
│  ├─ Red bar for Negative (3%)
│  └─ Yellow bar for Neutral (2%)
├─ Show reviewed text
└─ Enable Copy & Analyze buttons
```

---

## Component Interaction Diagram

```
┌─────────────────────────────────────────────────────────────┐
│  FRONTEND (Browser Tab)                                     │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ HTML (Structure)                                      │  │
│  │ • Form, buttons, display areas                        │  │
│  │ • Semantic elements for accessibility                 │  │
│  └───────────────────────────────────────────────────────┘  │
│           │                                                  │
│           ├───────────────────────────────────────────────┐  │
│           │                                               │  │
│           ▼                                               ▼  │
│  ┌──────────────────┐                          ┌──────────┐ │
│  │ CSS              │                          │ JavaScript
│  │ (Presentation)   │                          │ (Logic) │ │
│  │                  │                          │        │ │
│  │ • Animations     │ ◄────Events────────────► │ DOM    │ │
│  │ • Colors         │                          │ Handler │ │
│  │ • Layout         │                          │        │ │
│  │ • Responsive     │                          │ API    │ │
│  │ • Gradients      │                          │ Caller │ │
│  │ • Particles      │                          │        │ │
│  └──────────────────┘                          └────┬───┘ │
│                                                     │      │
│                                                     │HTTP  │
│                                            POST/predict   │
│                                                     │      │
└─────────────────────────────────────────────────────┼──────┘
                                                      │
                                                      ▼
┌─────────────────────────────────────────────────────────────┐
│  BACKEND (Python Flask Server)                              │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ app.py - Flask Application                            │  │
│  │                                                        │  │
│  │ @app.route('/predict', methods=['POST'])              │  │
│  │ ├─ Receive JSON request                               │  │
│  │ ├─ Parse review text                                  │  │
│  │ ├─ Validate input                                     │  │
│  │ ├─ Load model.predict()                               │  │
│  │ └─ Return JSON response                               │  │
│  └───────────────────────────────────────────────────────┘  │
│           │                                                  │
│           └──────────────────────────────┐                   │
│                                          │                   │
│                                          ▼                   │
│                    ┌──────────────────────────────────────┐  │
│                    │ ML Pipeline (In Memory)              │  │
│                    │                                      │  │
│                    │ Pipeline([                           │  │
│                    │   ('tfidf', TfidfVectorizer),        │  │
│                    │   ('clf', LogisticRegression)        │  │
│                    │ ])                                   │  │
│                    │                                      │  │
│                    │ ┌────────────────────────────────┐   │  │
│                    │ │ TfidfVectorizer (vectorizer.pkl)   │  │
│                    │ │ • Fitted on training data          │  │
│                    │ │ • Knows vocabulary (1000 words)    │  │
│                    │ │ • Transforms text → numbers        │  │
│                    │ └────────────────────────────────┘   │  │
│                    │              │                        │  │
│                    │              ▼                        │  │
│                    │ ┌────────────────────────────────┐   │  │
│                    │ │ LogisticRegression (model.pkl)    │  │
│                    │ │ • Trained on 60 reviews           │  │
│                    │ │ • 3 classes: Pos/Neg/Neu         │  │
│                    │ │ • Learned decision boundaries     │  │
│                    │ └────────────────────────────────┘   │  │
│                    │              │                        │  │
│                    │              ▼                        │  │
│                    │        Prediction Output              │  │
│                    │    (sentiment + probabilities)        │  │
│                    └──────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                          │
                          │ JSON Response
                          │
                          ▼
┌─────────────────────────────────────────────────────────────┐
│  FRONTEND (Continues)                                       │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ JavaScript Processes Response                         │  │
│  │ ├─ Parse JSON                                         │  │
│  │ ├─ Update DOM elements                                │  │
│  │ ├─ Trigger CSS animations                             │  │
│  │ └─ Display result to user                             │  │
│  └───────────────────────────────────────────────────────┘  │
│           │                                                  │
│           ▼                                                  │
│      User Sees Beautiful                                     │
│      Animated Result! ✨                                    │
└─────────────────────────────────────────────────────────────┘
```

---

## Technology Stack

```
FRONTEND STACK
├─ HTML5
│  ├─ Semantic structure
│  ├─ Form elements
│  └─ Accessibility features
├─ CSS3
│  ├─ Gradients & animations
│  ├─ Glassmorphism effect
│  ├─ Responsive design
│  └─ CSS animations
└─ JavaScript (Vanilla)
   ├─ Fetch API (HTTP requests)
   ├─ DOM manipulation
   ├─ Event handling
   └─ Animation control

BACKEND STACK
├─ Python 3.8+
├─ Flask (Web framework)
│  ├─ Routing
│  ├─ Request handling
│  └─ JSON responses
├─ Flask-CORS (Cross-origin support)
└─ Pickle (Model serialization)

ML/NLP STACK
├─ scikit-learn
│  ├─ TfidfVectorizer (text → numbers)
│  ├─ LogisticRegression (classifier)
│  └─ Pipeline (combined workflow)
└─ NumPy (numerical operations)

DEPLOYMENT STACK
├─ Python HTTP Server (frontend)
├─ Flask Dev Server (backend)
├─ Optional: Gunicorn (production)
└─ Optional: Nginx (reverse proxy)
```

---

## Request/Response Flow Details

### Complete Request Cycle

```
┌─────────────────────────────────────────────────────────────┐
│ 1. USER INTERACTION                                         │
│    User types review and clicks "Analyze"                   │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 2. FRONTEND VALIDATION                                      │
│    JavaScript checks:                                        │
│    ├─ Review not empty                                       │
│    ├─ Review at least 5 chars                                │
│    ├─ Review max 500 chars                                   │
│    └─ All pass? Continue                                     │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 3. SHOW LOADING STATE                                       │
│    ├─ Disable analyze button                                 │
│    ├─ Show loading spinner                                   │
│    └─ Display "Analyzing your review..."                    │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 4. SEND HTTP REQUEST                                        │
│    POST http://127.0.0.1:5000/predict                       │
│    Headers:                                                  │
│    ├─ Content-Type: application/json                        │
│    └─ Origin: http://localhost:8000                         │
│    Body:                                                     │
│    └─ {"review": "This product is amazing!"}                │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 5. BACKEND RECEIVES REQUEST                                 │
│    app.py:                                                   │
│    ├─ @app.route('/predict') triggered                      │
│    ├─ data = request.get_json()                             │
│    └─ review = data['review']                               │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 6. MODEL PREDICTION                                         │
│    ├─ prediction = model.predict([review])                  │
│    ├─ sentiment = prediction[0]  # e.g., "Positive"         │
│    ├─ probs = model.predict_proba([review])[0]              │
│    │  └─ [Positive_prob, Negative_prob, Neutral_prob]       │
│    └─ confidence = max(probs)                               │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 7. FORMAT RESPONSE                                          │
│    return {                                                  │
│      "success": true,                                        │
│      "review": "This product is amazing!",                   │
│      "sentiment": "Positive",                                │
│      "confidence": 0.95,                                     │
│      "confidence_percentage": 95,                            │
│      "probabilities": {                                      │
│        "Positive": 0.95,                                     │
│        "Negative": 0.03,                                     │
│        "Neutral": 0.02                                       │
│      }                                                       │
│    }                                                         │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 8. SEND HTTP RESPONSE                                       │
│    Status: 200 OK                                            │
│    Content-Type: application/json                            │
│    Body: [JSON from step 7]                                  │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 9. FRONTEND RECEIVES RESPONSE                               │
│    ├─ response.json() parsed                                 │
│    ├─ data.sentiment extracted                               │
│    ├─ data.confidence extracted                              │
│    └─ data.probabilities extracted                           │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 10. HIDE LOADING STATE                                      │
│     ├─ Hide loading spinner                                  │
│     ├─ Enable analyze button                                 │
│     └─ Show result section                                   │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 11. ANIMATE RESULT DISPLAY                                  │
│     ├─ Animate sentiment emoji with pop-in effect            │
│     ├─ Animate sentiment label with gradient                 │
│     ├─ Animate confidence bar fill                           │
│     ├─ Animate probability bar fills                         │
│     ├─ Animate number counters                               │
│     └─ Fade in reviewed text                                 │
└─────────────────────────────────────────────────────────────┘
                              ▼
┌─────────────────────────────────────────────────────────────┐
│ 12. USER SEES RESULT                                        │
│     ├─ Sentiment classification: Positive/Negative/Neutral   │
│     ├─ Emoji representation: 😊 / 😡 / 😐                   │
│     ├─ Confidence percentage: 95%                            │
│     ├─ Probability breakdown: Green/Red/Yellow bars          │
│     ├─ Original review text displayed                        │
│     ├─ "Copy Result" button - user can copy to clipboard     │
│     └─ "Analyze Another" button - reset for new review       │
└─────────────────────────────────────────────────────────────┘
```

---

## Error Handling Flow

```
┌─────────────────────────────────────────────────────────────┐
│ POSSIBLE ERRORS                                             │
└─────────────────────────────────────────────────────────────┘

1. Empty Review
   └─ Frontend validation → Show: "Please enter a review"

2. Review Too Short (<5 chars)
   └─ Frontend validation → Show: "Review must be at least 5 characters"

3. Backend Unreachable
   └─ Fetch fails → Show: "Cannot connect to server. Make sure..."

4. Model Not Loaded
   └─ /predict returns error → Show: "Model not loaded. Please restart..."

5. Invalid Response
   └─ JSON parse error → Show: "Error processing response"

6. Server Error (500)
   └─ Flask error → Show: "Error processing request"

All errors:
├─ Display in red banner
├─ Show error icon (⚠️)
├─ Auto-dismiss after 5 seconds
└─ Can be manually dismissed
```

---

## Performance Characteristics

```
TIMING
├─ Frontend Loading: <100ms
├─ API Response Time: 10-50ms (model inference)
├─ Animation Duration: 0.3-0.8s
├─ Total User Experience: <1 second

MEMORY
├─ Frontend JS: ~50KB
├─ Frontend CSS: ~30KB
├─ Backend (Python): ~30MB
├─ Loaded Model: ~1MB
├─ Total (at runtime): ~32MB

SCALABILITY
├─ Single backend instance: ~100 req/sec
├─ With threading: ~500 req/sec
├─ With Gunicorn (4 workers): ~2000 req/sec
├─ Bottleneck: Model loading time (cached)
└─ Optimization: Model caching already done
```

---

**This architecture allows for fast, real-time sentiment analysis with a beautiful, responsive UI!** 🚀
