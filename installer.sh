#!/bin/bash

INSTALL_PATH="/usr/local/bin/cls"

if [ "$EUID" -ne 0 ]; then 
    echo "Пожалуйста, используйте sudo: sudo ./install.sh"
    exit 1
fi

cat > "$INSTALL_PATH" << 'EOF'
#!/bin/bash
printf '\033[3J\033[H\033[2J'
EOF

# Делаем исполняемым
chmod +x "$INSTALL_PATH"

echo "Установка завершена"
echo "Скрипт установлен в $INSTALL_PATH"
echo "Используйте команду: cls"
