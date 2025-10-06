# 🔥 MODE ULTRA SIMPLE - FRICTION ZÉRO

## Installation (1 fois)
```bash
cd ~/elixir
source ~/.bashrc
```

## Utilisation (1 SEULE commande!)

```bash
k
```

**C'EST TOUT!** ⚡

## Ce qui se passe automatiquement:

1. ✅ Trouve le prochain kata non complété
2. ✅ Lance les tests
3. ✅ Affiche le résultat
4. ✅ Te propose des actions:
   - `e` - Ouvre vim pour coder
   - `r` - Re-teste
   - `n` - Passe au suivant
   - `s` - Voir les stats
   - `q` - Quitter

5. ✅ Incrémente automatiquement les `attempts`
6. ✅ Quand tu réussis → passe automatiquement au suivant
7. ✅ Vim configuré avec `F5` pour tester directement dedans

## Workflow complet = 1 commande!

```bash
k           # Lance tout
# → Tape 'e' pour éditer
# → Code ta solution
# → Appuie F5 dans vim pour tester
# → Ou quitte vim et tape 'r'
# → Recommence jusqu'à réussir
# → BOOM! Passe automatiquement au suivant
```

## Exemple de session:

```bash
$ k

🎯 Kata: kata_001_hello_world.exs
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[tests échouent]

Actions:
  e - Éditer dans vim
Choix: e

[vim s'ouvre]
[tu codes]
[tu appuies F5]
[tests passent!]
[tu quittes vim]

🎉 KATA COMPLÉTÉ! Appuie sur ENTRÉE pour le suivant...

[RECOMMENCE AUTOMATIQUEMENT AVEC KATA 002]
```

## Encore plus rapide:

Dans vim, une fois ouvert:
- `F5` = Teste ton code instantanément
- `:wq` = Sauvegarde et quitte pour retester

## Stats rapides:

Depuis le menu:
```
Choix: s
[affiche toutes tes stats]
```

## Résumé:

**AVANT:**
```bash
cd /home/evilryu117/elixir
elixir kata_042_any.exs
vim kata_042_any.exs
# édite attempts = 2
elixir kata_042_any.exs
# édite attempts = 3
elixir kata_042_any.exs
git reset --hard HEAD
# cherche le prochain kata
elixir kata_043_...
```

**MAINTENANT:**
```bash
k
```

**Friction réduite de 99%!** 🚀
