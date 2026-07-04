#!/bin/bash

SCRIPT_NAME=$(basename "$0")
SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

case "$1" in
    --date|-d)
        date
        ;;
    --logs|-l)
        N=${2:-100}
        for i in $(seq 1 $N); do
            filename="log${i}.txt"
            printf "Nazwa pliku: %s\nNazwa skryptu: %s\nData: %s\n" "$filename" "$SCRIPT_NAME" "$(date)" > "$filename"
        done
        echo "Utworzono ${N} plików logów."
        ;;
    --error|-e)
        N=${2:-100}
        for i in $(seq 1 $N); do
            mkdir -p "error${i}"
            filename="error${i}/error${i}.txt"
            printf "Nazwa pliku: error%s.txt\nNazwa skryptu: %s\nData: %s\n" "$i" "$SCRIPT_NAME" "$(date)" > "$filename"
        done
        echo "Utworzono ${N} katalogów z plikami błędów."
        ;;
    --init)
        REPO_URL=$(git remote get-url origin 2>/dev/null)
        if [ -z "$REPO_URL" ]; then
            echo "Błąd: Nie można znaleźć URL zdalnego repozytorium."
            exit 1
        fi
        git clone "$REPO_URL" .
        export PATH="$PATH:$SCRIPT_DIR"
        echo "Repozytorium sklonowane do bieżącego katalogu."
        echo "PATH zaktualizowany: dodano $SCRIPT_DIR"
        ;;
    --help|-h)
        echo "Dostępne opcje:"
        echo "  --date,  -d        Wyświetla dzisiejszą datę"
        echo "  --logs,  -l [N]    Tworzy N plików log (domyślnie 100)"
        echo "  --init             Klonuje repo do bieżącego katalogu i ustawia PATH"
        echo "  --error, -e [N]    Tworzy N katalogów errorX/errorX.txt (domyślnie 100)"
        echo "  --help,  -h        Wyświetla dostępne opcje"
        ;;
    *)
        echo "Nieznana opcja: $1"
        echo "Użyj --help lub -h aby zobaczyć dostępne opcje."
        exit 1
        ;;
esac
