# Multi-stage build pour optimiser la taille de l'image finale
FROM maven:3.9.7-eclipse-temurin-22 AS builder

# Copier les fichiers de configuration Maven
WORKDIR /app
COPY pom.xml .
COPY src ./src

# Construire l'application
RUN mvn clean package -DskipTests

# Image finale avec OpenJDK 22
FROM eclipse-temurin:22

# Créer un utilisateur non-root pour la sécurité
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Installer wget pour télécharger Lavalink
RUN apt-get update && apt-get install -y wget && rm -rf /var/lib/apt/lists/*

# Créer les répertoires nécessaires
WORKDIR /app
RUN mkdir -p /app/lavalink /app/logs /app/plugins

# Télécharger Lavalink
RUN wget -O /app/lavalink/Lavalink.jar https://github.com/lavalink-devs/Lavalink/releases/download/4.0.8/Lavalink.jar

# Copier le plugin YouTube déjà présent
COPY plugins/youtube-plugin-1.13.4.jar /app/plugins/

# Copier l'application construite
COPY --from=builder /app/target/shepard-1.1.0-SNAPSHOT.jar /app/shepard.jar

# Copier les fichiers de configuration
COPY src/main/resources/shepard.properties /app/
COPY src/main/resources/cookies.txt /app/
COPY src/main/resources/logback.xml /app/
COPY lavalink-application.yml /app/lavalink/application.yml
COPY start.sh /app/start.sh

# Rendre le script exécutable et changer la propriété des fichiers
RUN chmod +x /app/start.sh && chown -R appuser:appuser /app

# Passer à l'utilisateur non-root
USER appuser

# Exposer les ports
EXPOSE 8080 2333

ENTRYPOINT ["/app/start.sh"]
