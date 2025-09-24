FROM openjdk:17-alpine

WORKDIR /app

# Устанавливаем необходимые пакеты
RUN apk add --no-cache wget bash

# Скачиваем PaperMC 1.21.8
RUN wget -O paper.jar https://fill-data.papermc.io/v1/objects/8de7c52c3b02403503d16fac58003f1efef7dd7a0256786843927fa92ee57f1e/paper-1.21.8-60.jar

# Копируем скрипт запуска
COPY start.sh .
RUN chmod +x start.sh

# Создаем необходимые папки
RUN mkdir -p plugins world config

CMD ["./start.sh"]