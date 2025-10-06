# Kata 008: Somme d'une liste
# Écris une fonction qui somme tous les éléments d'une liste

defmodule Kata008 do
  def sum([]) do
    # TON CODE ICI
  end

  def sum([head | tail]) do
    # TON CODE ICI
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata008Test do
  use ExUnit.Case

  test "somme une liste" do
    assert Kata008.sum([1, 2, 3, 4]) == 10
    assert Kata008.sum([]) == 0
    assert Kata008.sum([5]) == 5
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(8, 1, start_time, attempts)

  _ ->
KataCelebration.fail("head + sum(tail)")
end
