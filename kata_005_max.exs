# Kata 005: Maximum
# Écris une fonction qui retourne le plus grand de deux nombres

defmodule Kata005 do
  def max(a, b) do
    # TON CODE ICI
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata005Test do
  use ExUnit.Case

  test "retourne le maximum" do
    assert Kata005.max(5, 3) == 5
    assert Kata005.max(1, 10) == 10
    assert Kata005.max(7, 7) == 7
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(5, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Utilise if/else ou max/2")
end
