from flask import Flask, request, jsonify
from flask_cors import CORS
import pickle
import numpy as np
from sklearn.metrics.pairwise import cosine_similarity
from sklearn.metrics import calinski_harabasz_score
import pandas as pd
import time
import psutil

app = Flask(__name__)

CORS(app, resources={r"/": {"origins": ""}})

clustering_model = pickle.load(open('C:\\Users\\sisil\\Downloads\\clustering_model_minmax.pkl', 'rb'))
scaler = pickle.load(open('C:\\Users\\sisil\\Downloads\\scaler_minmax.pkl', 'rb'))
x = pickle.load(open('C:\\Users\\sisil\\Downloads\\x_minmax.pkl', 'rb'))
df = pd.DataFrame(pickle.load(open('C:\\Users\\sisil\\Downloads\\recommendation_dict_minmax.pkl', 'rb')))
labels_agglo = pickle.load(open('C:\\Users\\sisil\\Downloads\\cluster_labels_minmax.pkl', 'rb'))

y = df['label']

def monitor_cpu_usage():
    return psutil.cpu_percent(interval=0.1)

def predict_plant_cosine(input_features):
    cpu_before = monitor_cpu_usage()
    
    start_time_total = time.time()

    start_time = time.time()
    input_scaled = scaler.transform([input_features])
    scale_time = time.time() - start_time

    start_time = time.time()
    cosine_sim = cosine_similarity(input_scaled, x)
    cosine_sim_time = time.time() - start_time

    start_time = time.time()
    most_similar_index = np.argmax(cosine_sim)
    argmax_time = time.time() - start_time

    start_time = time.time()
    suggested_crop = df.iloc[most_similar_index]['label']
    label_time = time.time() - start_time

    total_computation_time = time.time() - start_time_total

    cpu_after = monitor_cpu_usage()

    return suggested_crop, cpu_before, cpu_after, scale_time, cosine_sim_time, argmax_time, label_time, total_computation_time

@app.route('/apiformyrecommenderapp', methods=['POST'])
def recommendations():

    start_time = time.time()

    input_data = request.get_json()

    required_features = ['N', 'P', 'K', 'temperature', 'humidity', 'ph']
    if not all(feature in input_data for feature in required_features):
        return jsonify({"error": "Input data tidak lengkap"}), 400

    input_features = [input_data[feature] for feature in required_features]

    suggested_crop, cpu_before, cpu_after, scale_time, cosine_sim_time, argmax_time, label_time, total_computation_time = predict_plant_cosine(input_features)

    end_time = time.time()
    computation_time = end_time - start_time

    # Hitung CH Index untuk evaluasi
    ch_index = calinski_harabasz_score(x, labels_agglo)

    print(f"Rekomendasi Tanaman: {suggested_crop}")
    print(f"Waktu komputasi untuk scaling: {scale_time} detik")
    print(f"Waktu komputasi untuk perhitungan cosine similarity: {cosine_sim_time} detik")
    print(f"Waktu komputasi untuk pencarian indeks: {argmax_time} detik")
    print(f"Waktu komputasi untuk pengambilan label: {label_time} detik")
    print(f"Penggunaan CPU sebelum eksekusi: {cpu_before}%")
    print(f"Penggunaan CPU setelah eksekusi: {cpu_after}%")
    print(f"Waktu komputasi keseluruhan: {total_computation_time} detik")
    print(f"Waktu komputasi pada aplikasi: {computation_time} detik")

    return jsonify({
        "recommended_crop": suggested_crop,
        "computation_time": computation_time,
        "ch_index": ch_index,
        "cpu_before": cpu_before,
        "cpu_after": cpu_after,
        "scale_time": scale_time,
        "cosine_sim_time": cosine_sim_time,
        "argmax_time": argmax_time,
        "label_time": label_time,
        "total_computation_time": total_computation_time
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
