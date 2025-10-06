# 🚀 DÉMARRAGE ULTRA RAPIDE

## Installation (1 fois seulement)

```bash
cd ~/elixir
./setup_aliases.sh
source ~/.bashrc  # ou ~/.zshrc si tu utilises zsh
```

## Utilisation (3 commandes max!)

### Commande 1: Lance ton kata
```bash
k           # Lance automatiquement le prochain kata
# OU
k 42        # Lance le kata 42 directement
```

### Commande 2: Édite et teste
```bash
vim kata_042_any.exs   # Édite le fichier
# Modifie attempts = 2, 3, etc. à chaque test
k 42                   # Teste à nouveau
```

### Commande 3: Passe au suivant
```bash
kn          # Reset + passe au prochain kata automatiquement
```

### Bonus: Voir tes stats
```bash
ks          # Affiche toutes tes stats
```

## C'est tout! 🎯

**Workflow complet:**
```bash
k           # Lance le prochain
vim kata_*  # Code ta solution
k 42        # Teste (incrémente attempts à chaque fois!)
kn          # Reset et passe au suivant
```

**Répète jusqu'à 100! 🔥**

---

## Pourquoi c'est simple maintenant?

| Avant | Maintenant |
|-------|-----------|
| `cd /home/evilryu117/elixir` | Pas besoin! |
| `elixir kata_042_any.exs` | `k 42` |
| `elixir stats.exs` | `ks` |
| `git reset --hard HEAD` puis trouver le suivant | `kn` |

**Friction réduite de 90%!** ⚡
