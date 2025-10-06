# 🎯 100 Katas Elixir

Collection de 100 exercices progressifs pour maîtriser Elixir avec un système de célébration ultra-motivant! 🎉

## 🚀 Installation & Première Utilisation

```bash
# 1. Installe Elixir si ce n'est pas déjà fait
# Arch Linux: sudo pacman -S elixir
# Ubuntu: sudo apt install elixir
# macOS: brew install elixir

# 2. Active le système de célébration (une seule fois)
cd /home/evilryu117/elixir
elixir update_all_katas.exs

# 3. Commence le premier kata!
elixir kata_001_hello_world.exs
```

## 📖 Comment Faire un Kata

### Étape 1: Ouvre et édite le fichier
```bash
vim kata_001_hello_world.exs  # ou ton éditeur préféré
```

### Étape 2: Complète le code
Cherche les commentaires `# TON CODE ICI` et complète la fonction:
```elixir
defmodule Kata001 do
  def hello do
    "Hello, World!"  # ← TON CODE ICI
  end
end
```

### Étape 3: Lance les tests
```bash
elixir kata_001_hello_world.exs
```

### Résultats Possibles

#### ✅ SI TU RÉUSSIS:
Tu verras une **CÉLÉBRATION ÉPIQUE** avec:
- 🎉 Animation colorée
- 📊 Statistiques de réussite
- 📈 Barre de progression (X/100 katas)
- 🔥 Instructions pour le prochain défi
- 💯 Dopamine maximale garantie!

Exemple de sortie:
```
           🎆 ✨ 🌟
      KATA 001 RÉUSSI!
         FANTASTIQUE!
           💫 🎊 🎈

📊 STATISTIQUES:
   ✅ Tests réussis: 1/1
   🎯 Précision: 100%
   💪 Niveau Elixir: +1

📈 PROGRESSION GLOBALE:
   [████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░]
   1/100 katas (1%)

🔥 PROCHAIN DÉFI:
   1. git reset --hard HEAD
   2. elixir kata_002_*.exs
```

#### ❌ SI TU ÉCHOUES:
Tu verras un message d'encouragement avec une astuce:
```
❌ Pas encore... Tu y es presque! 💪
💡 Astuce: Retourne la string "Hello, World!"
```

### Étape 4: Reset pour le prochain kata
```bash
git reset --hard HEAD  # Restore le kata original
elixir kata_002_addition.exs  # Kata suivant!
```

## 📚 Progression des Katas

### 🟢 Basiques (1-30)
Parfait pour débuter avec Elixir
- **001-010**: Fondamentaux (hello world, arithmétique, listes)
- **011-020**: Strings et transformations basiques
- **021-030**: Énumérables et opérations sur listes

### 🔵 Intermédiaires (31-60)
Tu commences à maîtriser les concepts
- **031-040**: Fibonacci, patterns, recherche
- **041-050**: Prédicats, maps, structures imbriquées
- **051-060**: Pattern matching, case, cond, récursion

### 🟡 Avancés (61-80)
Les vrais défis commencent!
- **061-070**: Récursion terminale, comprehensions, structs
- **071-080**: Protocols, fonctions d'ordre supérieur

### 🔴 Expert (81-100)
Tu deviens un maître Elixir
- **081-090**: Composition, streams, binaires
- **091-100**: Manipulations avancées de listes

## 💡 Conseils & Astuces

### Pour Réussir les Katas
1. **Fais-les dans l'ordre** - La difficulté augmente progressivement
2. **Utilise `iex`** pour expérimenter:
   ```bash
   iex
   iex> Enum.map([1,2,3], fn x -> x * 2 end)
   [2, 4, 6]
   ```
3. **Lis la documentation**:
   ```elixir
   h Enum.map
   h String.split
   h List.first
   ```
4. **Ne triche pas!** L'apprentissage vient de la pratique

### Debugging
Si un kata ne marche pas:
```bash
# Test dans iex
iex kata_001_hello_world.exs

# Vérifie la syntaxe
elixir -c kata_001_hello_world.exs
```

### Raccourcis Utiles
```bash
# Alias pour aller plus vite
alias kata='elixir'
alias next='git reset --hard HEAD'

# Utilisation
kata kata_001_hello_world.exs
next
kata kata_002_addition.exs
```

## 🎓 Ressources Utiles

- [Documentation Elixir](https://hexdocs.pm/elixir/)
- [Enum Module](https://hexdocs.pm/elixir/Enum.html) - Le plus utilisé!
- [String Module](https://hexdocs.pm/elixir/String.html)
- [List Module](https://hexdocs.pm/elixir/List.html)

## 🏆 Objectif Final

Complète les **100 katas** et tu verras une célébration LÉGENDAIRE! 🎊

Tu maîtriseras:
- ✅ Pattern matching
- ✅ Récursion
- ✅ Énumérables (map, filter, reduce)
- ✅ Pipes et composition
- ✅ Structs et protocols
- ✅ Streams et lazy evaluation
- ✅ Et bien plus!

## 🔧 Maintenance

### Réinitialiser un kata spécifique
```bash
git checkout kata_015_contains.exs
```

### Réinitialiser tous les katas
```bash
git reset --hard HEAD
```

### Mettre à jour le système de célébration
```bash
elixir update_all_katas.exs
```

---

**Fait avec ❤️ pour devenir un ninja Elixir** 🥷

*Pratique quotidienne = Maîtrise garantie!* 💪🔥
