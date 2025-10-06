# Kata 026: Carré des éléments
# Écris une fonction qui met au carré chaque élément d'une liste

defmodule Kata026 do
  def square(list) do
    # TON CODE ICI (utilise Enum.map)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata026Test do
  use ExUnit.Case

  test "met au carré les éléments" do
    assert Kata026.square([1, 2, 3]) == [1, 4, 9]
    assert Kata026.square([0, 5]) == [0, 25]
    assert Kata026.square([]) == []
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(26, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
