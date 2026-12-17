# Reticulum mit Docker installieren

Diese Anleitung beschreibt die Installation des Reticulum-Daemons mit Docker
Compose. Dafür werden Docker Engine und das Docker-Compose-Plugin benötigt.

## 1. Repository herunterladen

Klonen Sie das Repository und wechseln Sie in dessen Verzeichnis:

```bash
git clone https://github.com/DerWossi/Reticulum.git
cd Reticulum
```

Alternativ können Sie das Repository als ZIP-Datei herunterladen und entpacken.
Führen Sie die folgenden Befehle in dem Verzeichnis aus, das die Datei
`docker-compose.yml` enthält.

## 2. Container starten

Erstellen Sie das Container-Image aus dem Repository und starten Sie Reticulum
im Hintergrund:

```bash
docker compose build
docker compose up -d
```

Ein Download von GitHub Container Registry ist dafür nicht erforderlich.

Beim ersten Start erzeugt Reticulum automatisch eine Standardkonfiguration.
Prüfen Sie den Status des Daemons mit:

```bash
docker compose exec reticulum rnstatus
```

Die Protokollausgabe können Sie bei Bedarf live verfolgen:

```bash
docker compose logs -f reticulum
```

Beenden Sie die Anzeige mit `Ctrl+C`; der Container läuft dabei weiter.

## 3. Netzwerk und Konfiguration

Die mitgelieferte Compose-Konfiguration verwendet das Host-Netzwerk. Dadurch
kann Reticulums Standard-`AutoInterface` andere Geräte im lokalen Netzwerk
finden. Unter Linux wird dieser Netzwerkmodus nativ unterstützt. Unter Docker
Desktop muss Host Networking in den Einstellungen aktiviert sein. Falls Ihre
Docker-Umgebung diesen Modus nicht unterstützt, konfigurieren Sie stattdessen
ein Bridge-Netzwerk, veröffentlichen Sie die benötigten Ports und richten Sie
in Reticulum eine passende TCP- oder UDP-Schnittstelle ein.

Die Konfiguration, Identitäten und sonstigen Zustandsdaten liegen im
persistenten Docker-Volume `reticulum-data`. Die Konfigurationsdatei lässt sich
zum Bearbeiten aus dem Container kopieren:

```bash
docker compose cp reticulum:/home/reticulum/.reticulum/config ./config
```

Bearbeiten Sie die lokale Datei `config`, kopieren Sie sie zurück und starten
Sie den Dienst neu:

```bash
docker compose cp ./config reticulum:/home/reticulum/.reticulum/config
docker compose restart reticulum
```

## 4. Aktualisieren und beenden

Um Änderungen aus dem Repository zu übernehmen, aktualisieren Sie den Checkout,
erstellen Sie das Image erneut und starten Sie den Container damit neu:

```bash
git pull
docker compose build
docker compose up -d
```

Zum Stoppen und Entfernen des Containers verwenden Sie:

```bash
docker compose down
```

Das Daten-Volume bleibt dabei erhalten. Mit `docker compose down -v` wird es
ebenfalls gelöscht; dadurch gehen Konfiguration, Identitäten und weitere
gespeicherte Daten verloren.
