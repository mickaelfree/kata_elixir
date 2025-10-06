# Kata 007: Factorielle
# Écris une fonction qui calcule la factorielle d'un nombre (récursion)

defmodule Kata007 do
  def factorial(n) do
    # TON CODE ICI
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata007Test do
  use ExUnit.Case

  test "calcule la factorielle" do
    assert Kata007.factorial(0) == 1
    assert Kata007.factorial(1) == 1
    assert Kata007.factorial(5) == 120
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(7, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Pour n > 1: n * factorial(n - 1)")
end
