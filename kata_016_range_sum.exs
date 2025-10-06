# Kata 016: Somme d'un range
# Écris une fonction qui somme tous les nombres de 1 à n

defmodule Kata016 do
  def sum_range(n) do
    # TON CODE ICI (utilise Enum.sum et un range)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata016Test do
  use ExUnit.Case

  test "somme un range" do
    assert Kata016.sum_range(5) == 15
    assert Kata016.sum_range(1) == 1
    assert Kata016.sum_range(10) == 55
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(16, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
