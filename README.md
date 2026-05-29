# 🌱 Plant Recommendation System for Agricultural Land

A smart plant recommendation system based on **Hierarchical Clustering (Agglomerative)** that analyzes soil parameters to suggest the most suitable plants for agricultural land. Developed as a Final Project for the D4 Telecommunications Engineering program at **PENS (Politeknik Elektronika Negeri Surabaya)**.

---

## 📱 About The Project

This system helps farmers and agricultural practitioners determine the best plants to grow based on real-time soil conditions. IoT sensors collect soil parameter data which is then processed using the **Agglomerative Hierarchical Clustering (AHC)** algorithm to generate accurate plant recommendations.

---

## ✨ Features

- 🌿 Plant recommendations based on soil parameters (N, P, K, temperature, humidity, pH)
- 📡 Real-time IoT sensor data integration via **Firebase Realtime Database**
- 🗺️ Map visualization to display agricultural land locations
- 📱 Cross-platform mobile app built with **Flutter**
- 🎨 UI/UX designed with **Figma**
- ☁️ Cloud-based architecture for scalability

---

## 🛠️ Built With

| Technology | Description |
|---|---|
| [Flutter](https://flutter.dev/) | Cross-platform mobile application |
| [Flask](https://flask.palletsprojects.com/) | Backend server for Firebase & IoT sensor integration |
| [Firebase Realtime Database](https://firebase.google.com/) | Cloud database for real-time sensor data |
| [Jupyter Notebook](https://jupyter.org/) | AHC model development & analysis |
| [Figma](https://figma.com/) | UI/UX design |

---

## 📁 Project Structure

```
plant-recommender-system/
├── FILE DART FLUTTER/     # Flutter mobile application source code
├── FLASK/                 # Flask backend for Firebase & IoT integration
└── Metode AHC/            # Agglomerative Hierarchical Clustering notebook
```

---

## 🔬 Clustering Method

The recommendation engine uses **Agglomerative Hierarchical Clustering (AHC)** to group soil profiles based on:

- **N** – Nitrogen content
- **P** – Phosphorus content
- **K** – Potassium content
- **Temperature** – Soil/ambient temperature
- **Humidity** – Soil humidity level
- **pH** – Soil acidity level

Each cluster is mapped to a set of plants most suitable for that soil profile.

---

## 👩‍💻 Author

**Sisilia** – D4 Telecommunications Engineering, PENS  
GitHub: [@sisil22](https://github.com/sisil22)

---

## 📄 License

This project is for academic purposes. All rights reserved © 2024.
