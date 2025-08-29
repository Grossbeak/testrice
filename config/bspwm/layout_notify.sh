#!/bin/bash

#должен быть установлен xkb-switch
# Получаем текущую раскладку
prev_layout=$(xkb-switch -p)

# Бесконечный цикл проверки
while true; do
    current_layout=$(xkb-switch -p)
    if [ "$current_layout" != "$prev_layout" ]; then
        notify-send -t 1000 "⌨️ $current_layout" "Раскладка"
        prev_layout="$current_layout"
    fi
    sleep 0.1
done
