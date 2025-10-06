# Kata 011: Doubler les éléments
# Écris une fonction qui double chaque élément d'une liste

defmodule Kata011 do
  def double(list) do
    # TON CODE ICI (utilise Enum.map)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata011Test do
  use ExUnit.Case

  test "double les éléments" do
    assert Kata011.double([1, 2, 3]) == [2, 4, 6]
    assert Kata011.double([]) == []
    assert Kata011.double([0]) == [0]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(11, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Utilise Enum.map avec fn x -> x * 2 end")
end
