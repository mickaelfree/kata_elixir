# Kata 009: Longueur d'une liste
# Écris une fonction qui retourne la longueur d'une liste (récursion)

defmodule Kata009 do
  def length([]) do
    # TON CODE ICI
  end

  def length([_head | tail]) do
    # TON CODE ICI
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata009Test do
  use ExUnit.Case

  test "calcule la longueur" do
    assert Kata009.length([1, 2, 3]) == 3
    assert Kata009.length([]) == 0
    assert Kata009.length([1]) == 1
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(9, 1, start_time, attempts)

  _ ->
KataCelebration.fail("1 + length(tail)")
end
