# Kata 003: Multiplication
# Écris une fonction qui multiplie deux nombres

defmodule Kata003 do
  def multiply(a, b) do
    a * b
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 2  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata003Test do
  use ExUnit.Case

  test "multiplie deux nombres" do
    assert Kata003.multiply(2, 3) == 6
    assert Kata003.multiply(5, 0) == 0
    assert Kata003.multiply(-2, 3) == -6
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(3, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Utilise l'opérateur *")
end
