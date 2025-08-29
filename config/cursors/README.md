# 🖱️ Курсор Bibata-Modern-Classic

## 📋 Описание

Этот курсор `Bibata-Modern-Classic` обеспечивает единообразный внешний вид курсора во всех приложениях:
- **GTK2/GTK3** приложения
- **Qt** приложения  
- **X11** приложения
- **Терминалы** и другие приложения

## 🎨 Особенности

- **Современный дизайн** с закругленными краями
- **Черный цвет** для лучшей видимости
- **Размер 24px** для оптимального отображения
- **Поддержка всех типов** курсоров (pointer, text, resize, etc.)

## 🚀 Установка

### Автоматическая установка (рекомендуется)

```bash
cd dotfiles/config/cursors
./install-cursor.sh
```

### Ручная установка

1. **Скопировать курсор**:
```bash
mkdir -p ~/.local/share/icons
cp -r Bibata-Modern-Classic ~/.local/share/icons/
```

2. **Обновить кэш**:
```bash
gtk-update-icon-cache -f -t ~/.local/share/icons/Bibata-Modern-Classic
```

3. **Настроить GTK3**:
```bash
mkdir -p ~/.config/gtk-3.0
echo -e "[Settings]\ngtk-cursor-theme-name=Bibata-Modern-Classic\ngtk-cursor-theme-size=24" > ~/.config/gtk-3.0/settings.ini
```

4. **Настроить GTK2**:
```bash
echo -e 'gtk-cursor-theme-name = "Bibata-Modern-Classic"\ngtk-cursor-theme-size = 24' >> ~/.gtkrc-2.0
```

5. **Настроить Qt**:
```bash
mkdir -p ~/.config/qt5ct
echo -e "[Appearance]\ncursor_theme=Bibata-Modern-Classic" > ~/.config/qt5ct/qt5ct.conf
```

6. **Настроить X11**:
```bash
echo -e "Xcursor.theme: Bibata-Modern-Classic\nXcursor.size: 24" >> ~/.Xresources
xrdb -merge ~/.Xresources
```

## 🔧 Настройка

### Переменные окружения

Добавьте в ваш `~/.zshrc` или `~/.bashrc`:

```bash
export XCURSOR_THEME=Bibata-Modern-Classic
export XCURSOR_SIZE=24
```

### Применение изменений

После установки:
1. **Перезапустите приложения** для применения GTK/Qt настроек
2. **Перезагрузите систему** для применения всех изменений
3. **Или выполните**: `source ~/.zshrc` для применения переменных окружения

## 📁 Структура файлов

```
cursors/
├── Bibata-Modern-Classic/
│   ├── index.theme          # Метаданные темы
│   ├── cursor.theme         # Настройки курсора
│   └── cursors/             # Файлы курсоров
│       ├── left_ptr         # Основной курсор
│       ├── pointer          # Указатель
│       ├── text             # Текстовый курсор
│       └── ...              # Другие типы курсоров
├── install-cursor.sh        # Скрипт установки
└── README.md                # Этот файл
```

## 🐛 Устранение проблем

### Курсор не применяется в некоторых приложениях

1. **Проверьте права доступа**:
```bash
ls -la ~/.local/share/icons/Bibata-Modern-Classic
```

2. **Обновите кэш иконок**:
```bash
gtk-update-icon-cache -f -t ~/.local/share/icons/Bibata-Modern-Classic
```

3. **Проверьте настройки GTK**:
```bash
cat ~/.config/gtk-3.0/settings.ini
```

### Qt приложения не используют курсор

1. **Установите qt5ct** (если не установлен):
```bash
sudo pacman -S qt5ct
```

2. **Проверьте настройки Qt**:
```bash
cat ~/.config/qt5ct/qt5ct.conf
```

## 📝 Примечания

- Курсор автоматически интегрируется с вашими dotfiles
- При установке через RiceInstaller курсор будет доступен
- Скрипт установки безопасен и не требует прав root
- Все настройки сохраняются в пользовательских конфигурациях

## 🔗 Ссылки

- **Оригинальный курсор**: [Bibata Cursors](https://github.com/ful1e5/Bibata_Cursor)
- **Лицензия**: GPL-3.0
- **Версия**: 2.0.7 