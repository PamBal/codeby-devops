
#!/bin/bash

# Завершаем pipeline с ошибкой, если одна из команд завершилась неуспешно
set -o pipefail

# Константы: рабочая директория и пути к файлам
readonly WORK_DIR="$HOME/myfolder"

readonly GREETING_FILE="$WORK_DIR/file1"
readonly PERMISSIONS_FILE="$WORK_DIR/file2"
readonly RANDOM_FILE="$WORK_DIR/file3"
readonly EMPTY_FILE_1="$WORK_DIR/file4"
readonly EMPTY_FILE_2="$WORK_DIR/file5"

main() {
    local file
    local random_string

    # Создание рабочей директории
    mkdir -p "$WORK_DIR" || return 1

    # Файл 1: приветствие, дата и время
    echo "Hello, Gay" > "$GREETING_FILE" || return 1
    date >> "$GREETING_FILE" || return 1

    # Создание пустых файлов
    for file in "$PERMISSIONS_FILE" "$EMPTY_FILE_1" "$EMPTY_FILE_2"; do
        : > "$file" || return 1
    done

    # Файл 2: установка прав 777
    chmod 777 "$PERMISSIONS_FILE" || return 1

    # Файл 3: генерация 20 случайных символов
    random_string=$(od -An -N10 -tx1 /dev/urandom | tr -d '[:space:]') || return 1
    printf '%s\n' "$random_string" > "$RANDOM_FILE" || return 1

    return 0
}

main "$@"
