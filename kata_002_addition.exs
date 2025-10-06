# Kata 002: Addition
# Écris une fonction qui additionne deux nombres

defmodule Kata002 do
  def add(a, b) do
    a + b
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 2  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata002Test do
  use ExUnit.Case

  test "additionne deux nombres" do
    assert Kata002.add(2, 3) == 5
    assert Kata002.add(0, 0) == 0
    assert Kata002.add(-1, 1) == 0
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(2, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Utilise l'opérateur +")
end
