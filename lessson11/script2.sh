
#!/bin/bash

# Обработка ошибок в конвейерах команд
set -o pipefail

# Константы: рабочая директория и второй файл
readonly WORK_DIR="$HOME/myfolder"
readonly PERMISSIONS_FILE="$WORK_DIR/file2"

main() {
    local file
    local file_count

    # Проверка существования рабочей директории
    if [[ ! -d "$WORK_DIR" ]]; then
        echo "Директория не существует"
        return 0
    fi

    # Подсчёт количества файлов
    file_count=$(find "$WORK_DIR" -maxdepth 1 -type f | wc -l) || return 1
    echo "Количество файлов: $file_count"

    # Изменение прав второго файла с 777 на 664
    if [[ -f "$PERMISSIONS_FILE" ]]; then
        chmod 664 "$PERMISSIONS_FILE" || return 1
    fi

    # Обработка файлов в директории
    for file in "$WORK_DIR"/*; do

        # Пропускаем элементы, не являющиеся обычными файлами
        [[ -f "$file" ]] || continue

        # Удаляем пустые файлы
        if [[ ! -s "$file" ]]; then
            rm -- "$file" || return 1
        else
            # В непустых файлах оставляем только первую строку
            sed -i '2,$d' "$file" || return 1
        fi
    done

    return 0
}

main "$@"
