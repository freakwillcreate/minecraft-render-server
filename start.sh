#!/bin/bash

echo "Starting Minecraft Server on Render.com..."

# Создаем eula.txt если его нет
if [ ! -f eula.txt ]; then
    echo "eula=true" > eula.txt
    echo "Accepted EULA automatically"
fi

# Оптимизации для 2GB RAM на Render
java -Xms1G -Xmx2G \
-XX:+UseG1GC \
-XX:+UnlockExperimentalVMOptions \
-XX:MaxGCPauseMillis=100 \
-XX:+DisableExplicitGC \
-XX:G1NewSizePercent=30 \
-XX:G1MaxNewSizePercent=40 \
-XX:InitiatingHeapOccupancyPercent=75 \
-jar paper.jar nogui
