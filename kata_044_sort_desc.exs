# Kata 044: Trier en ordre décroissant
# Écris une fonction qui trie une liste en ordre décroissant

defmodule Kata044 do
  def sort_desc(list) do
    # TON CODE ICI (utilise Enum.sort avec :desc)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata044Test do
  use ExUnit.Case

  test "trie en ordre décroissant" do
    assert Kata044.sort_desc([3, 1, 4, 1, 5, 9]) == [9, 5, 4, 3, 1, 1]
    assert Kata044.sort_desc([1, 2, 3, 4, 5]) == [5, 4, 3, 2, 1]
    assert Kata044.sort_desc([1]) == [1]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(44, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
