+++
title = "Einführung in die wichtigsten Docker-CLI-Befehle"
date = "2026-11-30T08:51:17+01:00"
draft = false
+++


# Einführung in die wichtigsten Docker-CLI-Befehle

Hier ist eine kompakte Übersicht über die wichtigsten Docker-CLI-Befehle, unterteilt nach den typischen Arbeitsschritten im Alltag.
 
## 1. Images verwalten (Vorlagen)

Images sind die schreibgeschützten Baupläne für deine Container.

* `docker pull <image>`: Lädt ein Image von Docker Hub herunter (z. B. `docker pull nginx`).
* `docker images`: Listet alle lokal gespeicherten Images auf.
* `docker build -t <name>:<tag> .`: Erstellt ein eigenes Image aus einem `Dockerfile` im aktuellen Verzeichnis (`.`).
* `docker rmi <image>`: Löscht ein lokales Image.

## 2. Container starten & steuern (Laufende Instanzen)

Container sind die isolierten, laufenden Anwendungen, die aus Images erstellt werden.

* `docker run -d -p 8080:80 --name mein-web nginx`: Startet einen neuen Container.
  * `-d`: Läuft im Hintergrund (*detached*).
  * `-p 8080:80`: Leitet Port 8080 deines Rechners auf Port 80 im Container um.
  * `--name`: Gibt dem Container einen lesbaren Namen.
* `docker ps`: Zeigt alle aktuell **laufenden** Container.
* `docker ps -a`: Zeigt **alle** Container (auch gestoppte).
* `docker stop <container>`: Stoppt einen laufenden Container sauber.
* `docker start <container>`: Startet einen gestoppten Container erneut.
* `docker rm <container>`: Löscht einen gestoppten Container (mit `-f` erzwingst du das Löschen eines laufenden Containers).

## 3. Fehlersuche & Interaktion 

Wenn eine Anwendung nicht so läuft wie geplant, helfen diese Befehle beim Blick ins Innere.

* `docker logs -f <container>`: Zeigt die Konsolenausgaben des Containers an (`-f` verfolgt die Logs live).
* `docker exec -it <container> bash`: Öffnet eine interaktive Shell (`bash` oder `sh`) im laufenden Container, um Befehle direkt darin auszuführen.
* `docker inspect <container>`: Gibt detaillierte Konfigurationen und Netzwerkinformationen im JSON-Format aus.

## 4. System aufräumen

Docker-Images und alte Container können schnell viel Speicherplatz belegen.

* `docker system prune`: Entfernt alle gestoppten Container, ungenutzte Netzwerke und verwaiste Images.
* `docker volume prune`: Löscht alle ungenutzten Datenspeicher (Volumes).

## Typischer Workflow in der Praxis

| Schritt | Befehl | Zweck |
| :--- | :--- | :--- |
| **1. Starten** | `docker run -d -p 8080:80 --name web nginx` | Webserver im Hintergrund starten |
| **2. Prüfen** | `docker ps` | Kontrollieren, ob der Container läuft |
| **3. Debuggen** | `docker logs web` | Prüfen, ob Fehler aufgetreten sind |
| **4. Aufräumen** | `docker stop web && docker rm web` | Container anhalten und entfernen |
