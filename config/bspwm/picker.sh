#!/bin/bash
# Выбор цвета + сохранение в историю
COLOR=$(xcolor --format hex) && \
echo "$COLOR" | xclip -selection clipboard && \
echo "$(date '+%Y-%m-%d %H:%M:%S') $COLOR" >> ~/.xcolor_history && \
notify-send -t 1500 "Color Picked" "$COLOR"