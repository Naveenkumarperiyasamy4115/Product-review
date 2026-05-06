# 🎓 Advanced Configuration & Customization Guide

---

## 🎨 Customizing the UI

### Change Color Scheme
Edit `frontend/style.css` in the `:root` section:

```css
:root {
    --color-primary: #7c3aed;        /* Change purple */
    --color-secondary: #06b6d4;      /* Change cyan */
    --color-success: #10b981;        /* Change green (Positive) */
    --color-warning: #f59e0b;        /* Change amber (Neutral) */
    --color-danger: #ef4444;         /* Change red (Negative) */
}
```

**Popular Color Schemes:**

**Dark Blue:**
```css
--color-primary: #3b82f6;
--color-secondary: #1d4ed8;
--color-success: #22c55e;
--color-warning: #eab308;
--color-danger: #dc2626;
```

**Cyberpunk:**
```css
--color-primary: #ff006e;
--color-secondary: #00f5ff;
--color-success: #00ff41;
--color-warning: #ffbe0b;
--color-danger: #ff0040;
```

**Ocean:**
```css
--color-primary: #0ea5e9;
--color-secondary: #06b6d4;
--color-success: #14b8a6;
--color-warning: #f59e0b;
--color-danger: #f43f5e;
```

### Change Animation Speed
Edit `frontend/style.css`:

```css
:root {
    --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    /* Change 0.3s to 0.1s (faster) or 0.5s (slower) */
}
```

### Modify Background Particles
Edit `frontend/particles.js`:

```javascript
this.particleCount = 30;  // Change particle count (lower = fewer, more performance)
this.radius = Math.random() * 2 + 1;  // Change particle size
this.maxOpacity = Math.random() * 0.5 + 0.1;  // Change transparency
```

---

## 🧠 Customizing the ML Model

### Add More Training Data
Edit `model/sample_data.py`:

```python
expanded_reviews = [
    # Add your reviews here
    ("Amazing product, very satisfied!", "Positive"),
    ("Not good quality.", "Negative"),
    ("Average product.", "Neutral"),
    # ... more reviews
]

all_reviews = reviews_data + expanded_reviews
```

Then retrain: `python model/train_model.py`

### Improve Model Accuracy

**1. Use Different Algorithm (Naive Bayes):**

Edit `model/train_model.py`:
```python
from sklearn.naive_bayes import MultinomialNB

pipeline = Pipeline([
    ('tfidf', TfidfVectorizer(...)),
    ('classifier', MultinomialNB())  # Instead of LogisticRegression
])
```

**2. Use SVM (Support Vector Machine):**
```python
from sklearn.svm import LinearSVC

pipeline = Pipeline([
    ('tfidf', TfidfVectorizer(...)),
    ('classifier', LinearSVC(max_iter=2000))
])
```

**3. Use Random Forest:**
```python
from sklearn.ensemble import RandomForestClassifier

pipeline = Pipeline([
    ('tfidf', TfidfVectorizer(...)),
    ('classifier', RandomForestClassifier(n_estimators=100))
])
```

### Tune TF-IDF Parameters

Edit `model/train_model.py`:
```python
TfidfVectorizer(
    lowercase=True,
    stop_words='english',
    max_features=1000,      # Increase for more features
    ngram_range=(1, 2),     # (1,3) for trigrams too
    min_df=1,               # Minimum document frequency
    max_df=0.9,             # Maximum document frequency
    sublinear_tf=True       # Sublinear term frequency scaling
)
```

---

## 🚀 Advanced Flask Configuration

### Enable Debug Mode
Edit `backend/app.py`:
```python
app.run(
    debug=True,           # Enable debug mode
    host='127.0.0.1',
    port=5000,
    use_reloader=False
)
```

### Add Request Logging
Add to `backend/app.py`:
```python
@app.before_request
def log_request():
    print(f"Request: {request.method} {request.path}")

@app.after_request
def log_response(response):
    print(f"Response: {response.status_code}")
    return response
```

### Add Caching
```bash
pip install flask-caching
```

Add to `backend/app.py`:
```python
from flask_caching import Cache

cache = Cache(app, config={'CACHE_TYPE': 'simple'})

@app.route('/predict', methods=['POST'])
@cache.cached(timeout=60)
def predict():
    # ... prediction logic
```

---

## 📊 Advanced Frontend Features

### Add Dark/Light Mode Toggle
Add to `frontend/index.html`:
```html
<button id="themeToggle" class="theme-toggle">🌙</button>
```

Add to `frontend/script.js`:
```javascript
const themeToggle = document.getElementById('themeToggle');
themeToggle.addEventListener('click', () => {
    document.body.classList.toggle('light-mode');
    localStorage.setItem('theme', document.body.classList.contains('light-mode') ? 'light' : 'dark');
});
```

### Add Result History
Add to `frontend/script.js`:
```javascript
let predictionHistory = JSON.parse(localStorage.getItem('history')) || [];

function saveToHistory(review, sentiment, confidence) {
    predictionHistory.push({
        review, sentiment, confidence, timestamp: new Date()
    });
    localStorage.setItem('history', JSON.stringify(predictionHistory));
}
```

### Add Voice Input
Add to `frontend/index.html`:
```html
<button id="voiceBtn" class="voice-btn">🎤 Voice Input</button>
```

Add to `frontend/script.js`:
```javascript
const recognition = new (window.SpeechRecognition || window.webkitSpeechRecognition)();
document.getElementById('voiceBtn').addEventListener('click', () => {
    recognition.start();
    recognition.onresult = (event) => {
        reviewInput.value = event.results[0][0].transcript;
    };
});
```

---

## 🗄️ Database Integration (Optional)

### Add SQLite Support

Install: `pip install flask-sqlalchemy`

Add to `backend/app.py`:
```python
from flask_sqlalchemy import SQLAlchemy
from datetime import datetime

app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///predictions.db'
db = SQLAlchemy(app)

class Prediction(db.Model):
    id = db.Column(db.Integer, primary_key=True)
    review = db.Column(db.String(500))
    sentiment = db.Column(db.String(20))
    confidence = db.Column(db.Float)
    timestamp = db.Column(db.DateTime, default=datetime.utcnow)

@app.route('/predict', methods=['POST'])
def predict():
    # ... existing code ...
    
    # Save to database
    prediction = Prediction(
        review=review,
        sentiment=prediction_result,
        confidence=confidence
    )
    db.session.add(prediction)
    db.session.commit()
```

### Add PostgreSQL Support

Install: `pip install psycopg2-binary`

```python
app.config['SQLALCHEMY_DATABASE_URI'] = 'postgresql://user:password@localhost/reviews_db'
```

---

## 🔐 Security Enhancements

### Add Input Validation
```python
from bleach import clean

@app.route('/predict', methods=['POST'])
def predict():
    review = clean(data['review'], tags=[], strip=True)
    # Remove HTML tags and sanitize
```

### Add Rate Limiting
Install: `pip install Flask-Limiter`

```python
from flask_limiter import Limiter
limiter = Limiter(app)

@app.route('/predict', methods=['POST'])
@limiter.limit("10 per minute")
def predict():
    # Limit to 10 requests per minute
```

### Add API Key Authentication
```python
@app.before_request
def check_api_key():
    if request.path == '/predict':
        api_key = request.headers.get('X-API-Key')
        if api_key != 'your-secret-key':
            return {'error': 'Unauthorized'}, 401
```

---

## 📈 Performance Optimization

### Compress Models
```python
import gzip
import pickle

# Compress model
with open('model.pkl', 'rb') as f:
    model = pickle.load(f)
    
with gzip.open('model.pkl.gz', 'wb') as f:
    pickle.dump(model, f)
```

### Use Async Predictions
```python
from concurrent.futures import ThreadPoolExecutor

executor = ThreadPoolExecutor(max_workers=4)

@app.route('/predict', methods=['POST'])
def predict():
    future = executor.submit(make_prediction, review)
    result = future.result(timeout=5)
```

### Cache Model in Memory
```python
model = None

@app.before_first_request
def load_model_once():
    global model
    model = load_model()  # Load only once
```

---

## 🐳 Docker Deployment

Create `Dockerfile`:
```dockerfile
FROM python:3.9-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .
EXPOSE 5000

CMD ["python", "backend/app.py"]
```

Build and run:
```bash
docker build -t review-classifier .
docker run -p 5000:5000 review-classifier
```

---

## 📱 Mobile App Integration

### React Native Frontend
```bash
npx create-react-native-app ReviewClassifier
# Use same API endpoint
```

### Flutter Frontend
```dart
Future<Map> predictSentiment(String review) async {
  final response = await http.post(
    Uri.parse('http://127.0.0.1:5000/predict'),
    body: jsonEncode({'review': review}),
    headers: {'Content-Type': 'application/json'},
  );
  return json.decode(response.body);
}
```

---

## 🧪 Testing

### Unit Tests
Create `test_model.py`:
```python
import unittest
from sklearn.pipeline import Pipeline

class TestModel(unittest.TestCase):
    def setUp(self):
        self.model = pickle.load(open('model/model.pkl', 'rb'))
    
    def test_positive_review(self):
        result = self.model.predict(["Amazing product!"])
        self.assertEqual(result[0], "Positive")

if __name__ == '__main__':
    unittest.main()
```

### API Tests
Create `test_api.py`:
```python
import requests

BASE_URL = 'http://127.0.0.1:5000'

def test_api():
    response = requests.post(
        f'{BASE_URL}/predict',
        json={'review': 'Great product!'}
    )
    assert response.status_code == 200
    assert 'sentiment' in response.json()
```

---

## 📊 Monitoring & Logging

### Advanced Logging
```python
import logging
from logging.handlers import RotatingFileHandler

handler = RotatingFileHandler('predictions.log', maxBytes=100000, backupCount=10)
app.logger.addHandler(handler)
app.logger.setLevel(logging.INFO)

app.logger.info(f'Prediction: {sentiment} ({confidence})')
```

### Add Metrics Dashboard
```bash
pip install prometheus-flask-exporter
```

```python
from prometheus_flask_exporter import PrometheusMetrics
metrics = PrometheusMetrics(app)
```

Access metrics: `http://127.0.0.1:5000/metrics`

---

## 🌐 Multi-Language Support

Add to `model/sample_data.py`:
```python
# Spanish reviews
spanish_reviews = [
    ("¡Este producto es increíble!", "Positive"),
    ("Calidad muy mala.", "Negative"),
]

# Train separate model for each language
```

---

## 💡 Tips for Production

1. **Use Gunicorn for production:**
   ```bash
   pip install gunicorn
   gunicorn -w 4 -b 0.0.0.0:5000 backend.app:app
   ```

2. **Use environment variables:**
   ```python
   import os
   DEBUG = os.getenv('DEBUG', False)
   MODEL_PATH = os.getenv('MODEL_PATH', 'model/model.pkl')
   ```

3. **Add error tracking:**
   ```bash
   pip install sentry-sdk
   ```

4. **Use SSL certificates:**
   ```python
   app.run(ssl_context=('cert.pem', 'key.pem'))
   ```

---

**More customization options available on request!** 🚀
