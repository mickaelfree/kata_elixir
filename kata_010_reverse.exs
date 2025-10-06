# Kata 010: Inverser une liste
# Écris une fonction qui inverse une liste

defmodule Kata010 do
  def reverse(list) do
    # TON CODE ICI (utilise Enum.reverse ou récursion)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata010Test do
  use ExUnit.Case

  test "inverse une liste" do
    assert Kata010.reverse([1, 2, 3]) == [3, 2, 1]
    assert Kata010.reverse([]) == []
    assert Kata010.reverse([1]) == [1]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(10, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Utilise Enum.reverse/1")
end
