#!/usr/bin/env bash
# Script ultime - fait TOUT automatiquement

KATA_DIR="$HOME/elixir"
cd "$KATA_DIR"

# Fonction pour auto-incrémenter attempts
auto_increment_attempts() {
    local file="$1"
    # Trouve la ligne avec attempts = N
    local current=$(grep -oP 'attempts = \K\d+' "$file" | head -1)
    if [ -n "$current" ]; then
        local next=$((current + 1))
        sed -i "s/attempts = $current/attempts = $next/" "$file"
        echo "📝 Tentative #$next"
    fi
}

# Fonction pour exécuter et boucler
run_kata() {
    local file="$1"

    while true; do
        clear
        echo "🎯 Kata: $file"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""

        # Execute
        OUTPUT=$(elixir "$file" 2>&1)
        echo "$OUTPUT"

        # Check si réussi
        if echo "$OUTPUT" | grep -q "KATA.*RÉUSSI"; then
            echo ""
            echo "🎉 KATA COMPLÉTÉ! Appuie sur ENTRÉE pour le suivant..."
            read
            # Reset et lance le prochain
            git reset --hard HEAD 2>/dev/null || true
            exec "$0"
        fi

        echo ""
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "Actions:"
        echo "  e - Éditer dans vim"
        echo "  r - Re-tester"
        echo "  n - Passer au suivant (skip)"
        echo "  s - Voir les stats"
        echo "  q - Quitter"
        echo ""
        read -p "Choix: " choice

        case "$choice" in
            e)
                # Ouvre vim avec config pour tester rapidement
                vim "+set autowrite" "+map <F5> :w<CR>:!elixir %<CR>" "$file"
                auto_increment_attempts "$file"
                ;;
            r)
                auto_increment_attempts "$file"
                ;;
            n)
                git reset --hard HEAD 2>/dev/null || true
                exec "$0"
                ;;
            s)
                elixir stats.exs
                read -p "Appuie sur ENTRÉE pour continuer..."
                ;;
            q)
                exit 0
                ;;
            *)
                auto_increment_attempts "$file"
                ;;
        esac
    done
}

# Trouve le prochain kata
if [ -z "$1" ]; then
    NEXT=$(elixir -e '
        stats = if File.exists?(".kata_stats.json") do
            File.read!(".kata_stats.json") |> JSON.decode!()
        else
            %{}
        end

        completed = Map.get(stats, "katas", %{})

        next_kata = Enum.find(1..100, fn n ->
            not Map.has_key?(completed, Integer.to_string(n))
        end) || 1

        IO.puts(String.pad_leading(Integer.to_string(next_kata), 3, "0"))
    ')

    FILE=$(ls kata_${NEXT}_*.exs 2>/dev/null | head -1)
elif [[ "$1" =~ ^[0-9]+$ ]]; then
    NUM=$(printf "%03d" $1)
    FILE=$(ls kata_${NUM}_*.exs 2>/dev/null | head -1)
else
    FILE="$1"
fi

if [ -z "$FILE" ] || [ ! -f "$FILE" ]; then
    echo "❌ Kata introuvable"
    exit 1
fi

run_kata "$FILE"
