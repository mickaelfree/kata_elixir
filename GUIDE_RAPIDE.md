# 🚀 GUIDE RAPIDE - Katas Elixir

## ⚡ Démarrage Ultra-Rapide

```bash
# 1. Ouvre un kata
vim kata_001_hello_world.exs

# 2. Complète le code (cherche "TON CODE ICI")
# 3. Lance les tests
elixir kata_001_hello_world.exs

# 4. Si réussi, reset et passe au suivant!
git reset --hard HEAD
elixir kata_002_addition.exs
```

## 📝 Comment Tester un Kata

### Exemple avec kata_001:

**1. Ouvre le fichier:**
```bash
vim kata_001_hello_world.exs
```

**2. Tu verras ça:**
```elixir
defmodule Kata001 do
  def hello do
    # TON CODE ICI    ← Écris ton code ici!
  end
end
```

**3. Complète-le:**
```elixir
defmodule Kata001 do
  def hello do
    "Hello, World!"   ← Ta solution!
  end
end
```

**4. Sauvegarde et lance:**
```bash
:wq                              # Dans vim
elixir kata_001_hello_world.exs  # Lance les tests
```

## 🎉 Que se Passe-t-il?

### ✅ Si TU RÉUSSIS:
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
   [████░░░░░░░░░░░░░░░░░░░░░░░░]
   1/100 katas (1%)

🔥 PROCHAIN DÉFI:
   1. git reset --hard HEAD
   2. elixir kata_002_*.exs
```

### ❌ Si TU ÉCHOUES:
```
❌ Pas encore... Tu y es presque! 💪
💡 Astuce: Retourne la string "Hello, World!"
```

## 💡 Astuces Pro

### Tester dans iex (REPL)
```bash
iex
iex> defmodule Test do
...>   def hello, do: "Hello, World!"
...> end
iex> Test.hello()
"Hello, World!"  # ✅ Ça marche!
```

### Voir la Documentation
```bash
iex
iex> h Enum.map
iex> h String.split
iex> h List.first
```

### Raccourcis Shell
```bash
# Ajoute ça à ton .bashrc ou .zshrc
alias kata='elixir'
alias next='git reset --hard HEAD'

# Utilisation
kata kata_001_hello_world.exs
next  # Reset automatique!
kata kata_002_addition.exs
```

### Voir un Kata Sans le Modifier
```bash
less kata_001_hello_world.exs
# ou
cat kata_001_hello_world.exs
```

## 🔥 Workflow Optimal

```bash
# 1. Fais un kata
vim kata_042_any.exs           # Édite
elixir kata_042_any.exs         # Test

# 2a. Si échec → Réessaye
vim kata_042_any.exs           # Corrige
elixir kata_042_any.exs         # Retest

# 2b. Si succès → Suivant!
git reset --hard HEAD          # Reset
elixir kata_043_sort.exs       # Prochain!
```

## 🎯 Objectifs Quotidiens

### Débutant (Semaine 1-2)
- **Objectif**: 3-5 katas/jour
- **Focus**: Katas 1-30 (Basiques)
- **Temps**: ~30-45 min/jour

### Intermédiaire (Semaine 3-4)
- **Objectif**: 5-7 katas/jour
- **Focus**: Katas 31-60 (Intermédiaires)
- **Temps**: ~45-60 min/jour

### Avancé (Semaine 5+)
- **Objectif**: 7-10 katas/jour
- **Focus**: Katas 61-100 (Avancés/Experts)
- **Temps**: ~60-90 min/jour

## 🐛 Problèmes Courants

### "Syntax Error"
```bash
# Vérifie ta syntaxe
elixir -c kata_001_hello_world.exs
```

### "Module not found"
```bash
# Tu es dans le bon dossier?
cd /home/evilryu117/elixir
ls kata_*.exs
```

### "Permission denied"
```bash
# Rends le fichier exécutable
chmod +x kata_001_hello_world.exs
```

## 📚 Modules les Plus Utilisés

### Enum (Le plus important!)
```elixir
Enum.map([1,2,3], fn x -> x * 2 end)     # [2, 4, 6]
Enum.filter([1,2,3,4], fn x -> rem(x,2) == 0 end)  # [2, 4]
Enum.reduce([1,2,3], 0, fn x, acc -> x + acc end)  # 6
```

### String
```elixir
String.upcase("hello")          # "HELLO"
String.split("a,b,c", ",")      # ["a", "b", "c"]
String.length("hello")          # 5
```

### List
```elixir
List.first([1,2,3])            # 1
List.last([1,2,3])             # 3
List.flatten([[1,2],[3,4]])    # [1, 2, 3, 4]
```

## 🏆 Checklist de Progression

```
[ ] Jour 1: Katas 1-5    (Bases absolues)
[ ] Jour 2: Katas 6-10   (Listes basiques)
[ ] Jour 3: Katas 11-15  (Enum basiques)
[ ] Jour 4: Katas 16-20  (Strings)
[ ] Jour 5: Katas 21-25  (Plus de strings)
[ ] Jour 6: Katas 26-30  (Enum avancés)
[ ] Jour 7: Révision des 30 premiers
[ ] ...
[ ] Jour 21: KATA 100 COMPLÉTÉ! 🎉
```

## 💪 Motivation

> **"Un kata par jour garde les bugs au loin!"**

- ✅ Chaque kata complété = +1 niveau
- 🔥 10 katas = Tu comprends Elixir
- ⚡ 30 katas = Tu codes en Elixir
- 🚀 60 katas = Tu maîtrises Elixir
- 🏆 100 katas = TU ES Elixir

---

**Prêt? GO! 🎯**

```bash
elixir kata_001_hello_world.exs
```
