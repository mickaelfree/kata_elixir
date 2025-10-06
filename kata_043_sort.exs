# Kata 043: Trier une liste
# Écris une fonction qui trie une liste en ordre croissant

defmodule Kata043 do
  def sort(list) do
    # TON CODE ICI (utilise Enum.sort)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata043Test do
  use ExUnit.Case

  test "trie une liste" do
    assert Kata043.sort([3, 1, 4, 1, 5, 9]) == [1, 1, 3, 4, 5, 9]
    assert Kata043.sort([5, 4, 3, 2, 1]) == [1, 2, 3, 4, 5]
    assert Kata043.sort([1]) == [1]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(43, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
