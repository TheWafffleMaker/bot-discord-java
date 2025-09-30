#!/bin/bash
set -e

echo "Démarrage de Lavalink..."
java -jar /app/lavalink/Lavalink.jar --spring.config.location=/app/lavalink/application.yml &
LAVALINK_PID=$!

echo "Attente du démarrage de Lavalink (10 secondes)..."
sleep 10

echo "Démarrage de l'application Shepard..."
java -jar /app/shepard.jar &
APP_PID=$!

# Fonction pour gérer l'arrêt propre
cleanup() {
    echo "Arrêt des services..."
    kill $APP_PID 2>/dev/null
    kill $LAVALINK_PID 2>/dev/null
    wait
    exit 0
}

trap cleanup SIGTERM SIGINT

# Attendre que les processus se terminent
wait
