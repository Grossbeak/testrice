#!/bin/bash

# Скрипт для установки курсора Bibata-Modern-Classic
# Обеспечивает работу курсора в GTK, Qt и других приложениях

set -e

# Цвета для вывода
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Функция для вывода сообщений
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Основная функция установки
install_cursor() {
    print_status "Установка курсора Bibata-Modern-Classic..."
    
    # Создание директорий
    CURSOR_DIR="$HOME/.local/share/icons"
    mkdir -p "$CURSOR_DIR"
    
    # Копирование курсора
    if [ -d "Bibata-Modern-Classic" ]; then
        cp -r Bibata-Modern-Classic "$CURSOR_DIR/"
        print_success "Курсор скопирован в $CURSOR_DIR"
    else
        print_error "Папка курсора не найдена!"
        exit 1
    fi
    
    # Обновление кэша иконок
    print_status "Обновление кэша иконок..."
    if command -v gtk-update-icon-cache &> /dev/null; then
        gtk-update-icon-cache -f -t "$CURSOR_DIR/Bibata-Modern-Classic"
        print_success "GTK кэш обновлен"
    fi
    
    # Настройка GTK курсора
    print_status "Настройка GTK курсора..."
    GTK_SETTINGS="$HOME/.config/gtk-3.0/settings.ini"
    mkdir -p "$(dirname "$GTK_SETTINGS")"
    
    # Создание или обновление gtk-3.0/settings.ini
    if [ ! -f "$GTK_SETTINGS" ]; then
        cat > "$GTK_SETTINGS" << 'EOF'
[Settings]
gtk-cursor-theme-name=Bibata-Modern-Classic
gtk-cursor-theme-size=24
EOF
    else
        # Обновляем существующий файл
        if ! grep -q "gtk-cursor-theme-name" "$GTK_SETTINGS"; then
            echo "gtk-cursor-theme-name=Bibata-Modern-Classic" >> "$GTK_SETTINGS"
        else
            sed -i 's/gtk-cursor-theme-name=.*/gtk-cursor-theme-name=Bibata-Modern-Classic/' "$GTK_SETTINGS"
        fi
        
        if ! grep -q "gtk-cursor-theme-size" "$GTK_SETTINGS"; then
            echo "gtk-cursor-theme-size=24" >> "$GTK_SETTINGS"
        else
            sed -i 's/gtk-cursor-theme-size=.*/gtk-cursor-theme-size=24/' "$GTK_SETTINGS"
        fi
    fi
    
    # Настройка GTK2 курсора
    print_status "Настройка GTK2 курсора..."
    GTK2_SETTINGS="$HOME/.gtkrc-2.0"
    if [ ! -f "$GTK2_SETTINGS" ]; then
        cat > "$GTK2_SETTINGS" << 'EOF'
gtk-cursor-theme-name = "Bibata-Modern-Classic"
gtk-cursor-theme-size = 24
EOF
    else
        # Обновляем существующий файл
        if ! grep -q "gtk-cursor-theme-name" "$GTK2_SETTINGS"; then
            echo 'gtk-cursor-theme-name = "Bibata-Modern-Classic"' >> "$GTK2_SETTINGS"
        else
            sed -i 's/gtk-cursor-theme-name = ".*"/gtk-cursor-theme-name = "Bibata-Modern-Classic"/' "$GTK2_SETTINGS"
        fi
        
        if ! grep -q "gtk-cursor-theme-size" "$GTK2_SETTINGS"; then
            echo "gtk-cursor-theme-size = 24" >> "$GTK2_SETTINGS"
        else
            sed -i 's/gtk-cursor-theme-size = .*/gtk-cursor-theme-size = 24/' "$GTK2_SETTINGS"
        fi
    fi
    
    # Настройка Qt курсора
    print_status "Настройка Qt курсора..."
    QT_SETTINGS="$HOME/.config/qt5ct/qt5ct.conf"
    mkdir -p "$(dirname "$QT_SETTINGS")"
    
    if [ ! -f "$QT_SETTINGS" ]; then
        cat > "$QT_SETTINGS" << 'EOF'
[Appearance]
cursor_theme=Bibata-Modern-Classic
EOF
    else
        # Обновляем существующий файл
        if ! grep -q "cursor_theme" "$QT_SETTINGS"; then
            echo "cursor_theme=Bibata-Modern-Classic" >> "$QT_SETTINGS"
        else
            sed -i 's/cursor_theme=.*/cursor_theme=Bibata-Modern-Classic/' "$QT_SETTINGS"
        fi
    fi
    
    # Настройка X11 курсора
    print_status "Настройка X11 курсора..."
    XRESOURCES="$HOME/.Xresources"
    if [ ! -f "$XRESOURCES" ]; then
        cat > "$XRESOURCES" << 'EOF'
Xcursor.theme: Bibata-Modern-Classic
Xcursor.size: 24
EOF
    else
        # Обновляем существующий файл
        if ! grep -q "Xcursor.theme" "$XRESOURCES"; then
            echo "Xcursor.theme: Bibata-Modern-Classic" >> "$XRESOURCES"
        else
            sed -i 's/Xcursor.theme:.*/Xcursor.theme: Bibata-Modern-Classic/' "$XRESOURCES"
        fi
        
        if ! grep -q "Xcursor.size" "$XRESOURCES"; then
            echo "Xcursor.size: 24" >> "$XRESOURCES"
        else
            sed -i 's/Xcursor.size:.*/Xcursor.size: 24/' "$XRESOURCES"
        fi
    fi
    
    # Обновление Xresources
    if command -v xrdb &> /dev/null; then
        xrdb -merge "$XRESOURCES"
        print_success "Xresources обновлен"
    fi
    
    # Настройка переменных окружения
    print_status "Настройка переменных окружения..."
    SHELL_CONFIG="$HOME/.zshrc"
    
    # Добавляем переменные в .zshrc если их нет
    if ! grep -q "XCURSOR_THEME" "$SHELL_CONFIG"; then
        echo "" >> "$SHELL_CONFIG"
        echo "# Курсор Bibata-Modern-Classic" >> "$SHELL_CONFIG"
        echo "export XCURSOR_THEME=Bibata-Modern-Classic" >> "$SHELL_CONFIG"
        echo "export XCURSOR_SIZE=24" >> "$SHELL_CONFIG"
    fi
    
    # Экспортируем переменные для текущей сессии
    export XCURSOR_THEME=Bibata-Modern-Classic
    export XCURSOR_SIZE=24
    
    print_success "Курсор Bibata-Modern-Classic установлен!"
    print_warning "Для применения изменений перезапустите приложения или перезагрузите систему"
    
    # Показываем информацию о курсоре
    echo
    print_status "Информация о курсоре:"
    echo "  - Название: Bibata-Modern-Classic"
    echo "  - Размер: 24px"
    echo "  - Поддерживаемые приложения: GTK2, GTK3, Qt, X11"
    echo "  - Расположение: $CURSOR_DIR/Bibata-Modern-Classic"
}

# Проверка прав доступа
if [ "$(id -u)" = 0 ]; then
    print_error "Этот скрипт НЕ должен запускаться от root!"
    exit 1
fi

# Запуск установки
install_cursor 