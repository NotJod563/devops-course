#!/bin/bash

# install_dev_tools.sh
# Скрипт для встановлення Docker, Docker Compose, Python та Django

set -e

echo "Початок встановлення DevOps-інструментів..."

# Оновлення списку пакетів
echo "Оновлення списку пакетів..."
sudo apt update -y

# Docker
echo "Перевірка Docker..."
if command -v docker &> /dev/null && docker --version &> /dev/null; then
    echo "Docker вже встановлено: $(docker --version)"
else
    echo "Встановлення Docker..."
    sudo apt install -y apt-transport-https ca-certificates curl gnupg lsb-release
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt update -y
    sudo apt install -y docker-ce docker-ce-cli containerd.io
    sudo usermod -aG docker $USER
    echo "Docker встановлено: $(docker --version)"
fi

# Docker Compose
echo "Перевірка Docker Compose..."
if docker compose version &> /dev/null; then
    echo "Docker Compose вже встановлено"
else
    echo "Встановлення Docker Compose..."
    sudo apt install -y docker-compose-plugin
    echo "Docker Compose встановлено: $(docker compose version)"
fi

# Python 3.9+
echo "Перевірка Python..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
    PYTHON_MAJOR=$(echo "$PYTHON_VERSION" | cut -d. -f1)
    PYTHON_MINOR=$(echo "$PYTHON_VERSION" | cut -d. -f2)
    if [ "$PYTHON_MAJOR" -ge 3 ] && [ "$PYTHON_MINOR" -ge 9 ]; then
        echo "Python вже встановлено: Python $PYTHON_VERSION"
    else
        echo "Python $PYTHON_VERSION знайдено, але потрібна версія 3.9+"
        sudo apt install -y python3 python3-pip python3-venv
        echo "Python оновлено: $(python3 --version)"
    fi
else
    echo "Встановлення Python..."
    sudo apt install -y python3 python3-pip python3-venv
    echo "Python встановлено: $(python3 --version)"
fi

# Django
echo "Перевірка Django..."
if python3 -m django --version &> /dev/null; then
    echo "Django вже встановлено: $(python3 -m django --version)"
else
    echo "Встановлення Django..."
    pip3 install --break-system-packages django
    echo "Django встановлено: $(python3 -m django --version)"
fi

echo "Встановлення завершено."
echo "Docker:         $(docker --version 2>/dev/null || echo 'не встановлено')"
echo "Docker Compose: $(docker compose version 2>/dev/null || echo 'не встановлено')"
echo "Python:         $(python3 --version 2>/dev/null || echo 'не встановлено')"
echo "Django:         $(python3 -m django --version 2>/dev/null || echo 'не встановлено')"
