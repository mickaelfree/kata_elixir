#!/usr/bin/env bash
# Script pour configurer les alias automatiquement

KATA_DIR="$HOME/elixir"
SHELL_RC=""

# Détecte le shell
if [ -n "$ZSH_VERSION" ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ]; then
    SHELL_RC="$HOME/.bashrc"
else
    echo "❌ Shell non supporté. Ajoute manuellement les alias."
    exit 1
fi

# Alias à ajouter
ALIASES="
# 🎯 Aliases pour les Katas Elixir
export PATH=\"\$HOME/elixir:\$PATH\"
alias k='$KATA_DIR/kata'
alias kn='$KATA_DIR/next'
alias ks='$KATA_DIR/kata stats'
"

# Vérifie si déjà présent
if grep -q "Aliases pour les Katas Elixir" "$SHELL_RC" 2>/dev/null; then
    echo "✅ Alias déjà configurés dans $SHELL_RC"
else
    echo "$ALIASES" >> "$SHELL_RC"
    echo "✅ Alias ajoutés à $SHELL_RC"
    echo ""
    echo "🎯 Utilisation:"
    echo "   k        - Lance le prochain kata"
    echo "   k 42     - Lance le kata 42"
    echo "   kn       - Reset et passe au suivant"
    echo "   ks       - Affiche tes stats"
    echo ""
    echo "⚡ Recharge ton shell: source $SHELL_RC"
fi
