# 🤖 Plateforme d'Apprentissage de l'IA Interactive

Une application web éducative en français pour apprendre le Machine Learning de manière interactive! Expérimentez avec différents jeux de données, entraînez des modèles d'IA et visualisez les résultats en temps réel.

## 🌟 Fonctionnalités

✨ **Interface Intuitive**: Guide pas à pas pour les débutants
📊 **5 Jeux de Données Intégrés**:
  - Iris (Classification florale)
  - Vin (Qualité du vin)
  - Diabète (Prédiction médicale)
  - Digits (Reconnaissance de chiffres manuscrits)
  - MNIST (Images de chiffres)

🧠 **4 Modèles d'IA**:
  - Régression Logistique (Classificateur linéaire)
  - Arbre de Décision (Questions oui/non)
  - Forêt Aléatoire (Ensemble d'arbres)
  - CNN (Réseau de neurones convolutif)

🎨 **Visualisations Interactives**:
  - Matrices de confusion
  - Importance des caractéristiques
  - Graphiques d'entraînement
  - Visualisation des couches de neurones

🇫🇷 **100% en Français**: Interface et contenu éducatif complet

## 🚀 Déploiement en Ligne

### Option 1: Render (Recommandé - Gratuit)

1. **Créez un compte** sur [Render.com](https://render.com)
2. **Créez un dépôt GitHub** avec votre projet
3. Sur Render, cliquez sur **"New +"** → **"Web Service"**
4. Connectez votre dépôt GitHub
5. Render détectera automatiquement `render.yaml` et déploiera l'application
6. Votre app sera en ligne en quelques minutes! 🎉

### Option 2: Railway (Très Simple - Gratuit)

1. **Créez un compte** sur [Railway.app](https://railway.app)
2. Cliquez sur **"New Project"** → **"Deploy from GitHub repo"**
3. Sélectionnez votre dépôt
4. Railway déploie automatiquement avec le `Procfile`
5. Cliquez sur l'URL générée pour accéder à votre app

### Option 3: PythonAnywhere (Pour Débutants)

1. Créez un compte gratuit sur [PythonAnywhere.com](https://www.pythonanywhere.com)
2. Uploadez vos fichiers via leur interface web
3. Configurez une Web App Flask
4. Installez les dépendances depuis `requirements.txt`

## 💻 Installation Locale

```bash
# Cloner le projet
git clone <votre-repo-url>
cd ai

# Installer les dépendances
pip install -r requirements.txt

# Lancer l'application
python app.py
```

Ouvrez votre navigateur et accédez à `http://localhost:5000`

## 📖 Comment Utiliser

### Étape 1: Choisir un Jeu de Données
- Sélectionnez parmi 5 jeux de données préchargés
- Iris, Vin, Diabète, Digits ou MNIST
- Visualisez un aperçu des échantillons

### Étape 2: Choisir un Modèle d'IA
- Parcourez les 4 modèles disponibles avec leurs descriptions
- Lisez la description détaillée de chaque modèle
- Ajustez les hyperparamètres pour expérimenter

### Étape 3: Entraîner Votre Modèle
- Click "Start Training" and watch the AI learn!
- Suivez les étapes d'entraînement en temps réel
- Le modèle apprend des patterns dans vos données

### Étape 4: Visualiser les Résultats
- Graphiques de performance magnifiques
- Matrices de confusion et métriques de précision
- Pour CNN: Explorez comment le réseau "voit" les images!

## 📦 Technologies Utilisées

- **Backend**: Flask (Python)
- **Frontend**: HTML5, CSS3, JavaScript, Bootstrap 5
- **ML/AI**: scikit-learn, TensorFlow/Keras
- **Visualisation**: Matplotlib, Seaborn
- **Données**: NumPy, Pandas

## 📂 Structure du Projet

```
ai/
├── app.py                  # Application Flask (backend)
├── requirements.txt        # Dépendances Python
├── Procfile               # Configuration déploiement
├── render.yaml            # Configuration Render
├── templates/
│   └── index.html         # Interface web principale
├── static/
│   ├── css/
│   │   └── style.css      # Styles et animations
│   └── js/
│       └── main.js        # Logique JavaScript
├── pretrained_models/     # Modèles entraînés (auto-créé)
├── venv/                  # Virtual environment
└── README.md              # This file
```

## Technologies Used

- **Backend**: Flask (Python web framework)
- **Machine Learning**: 
  - scikit-learn (traditional ML models)
  - TensorFlow/Keras (deep learning)
- **Data Processing**: pandas, numpy
- **Visualization**: matplotlib, seaborn
- **Frontend**: HTML5, CSS3, JavaScript, Bootstrap 5

## 🎓 Conseils Pédagogiques

- **Débutants**: Commencez avec Iris et Régression Logistique
- **Intermédiaire**: Expérimentez avec les hyperparamètres
- **Avancé**: Utilisez MNIST avec CNN et visualisez les couches
- **Comparez**: Entraînez différents modèles sur les mêmes données

## 🐛 Dépannage

**Erreur de port?**
Modifiez le port dans `app.py`:
```python
app.run(debug=True, port=5001)
```

**Entraînement trop long?**
Les CNN peuvent prendre du temps. Commencez avec moins d'époques (epochs).

**Erreur de mémoire?**
TensorFlow nécessite beaucoup de RAM pour MNIST. Essayez un dataset plus petit d'abord.

## 📝 Licence

MIT License - Projet libre pour l'éducation!

## 🤝 Contribution

Les contributions sont les bienvenues! N'hésitez pas à:
- Signaler des bugs
- Proposer de nouvelles fonctionnalités
- Améliorer la documentation
- Traduire dans d'autres langues

---

Fait avec ❤️ pour l'éducation en Intelligence Artificielle 🇫🇷
