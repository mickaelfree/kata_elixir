# Kata 030: Maximum d'une liste
# Écris une fonction qui trouve le maximum d'une liste

defmodule Kata030 do
  def max(list) do
    # TON CODE ICI (utilise Enum.max)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata030Test do
  use ExUnit.Case

  test "trouve le maximum" do
    assert Kata030.max([3, 1, 4, 1, 5]) == 5
    assert Kata030.max([10, 20, 5]) == 20
    assert Kata030.max([-1, -5, -3]) == -1
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(30, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
