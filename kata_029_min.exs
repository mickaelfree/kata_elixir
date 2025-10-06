# Kata 029: Minimum
# Écris une fonction qui trouve le minimum d'une liste

defmodule Kata029 do
  def min(list) do
    # TON CODE ICI (utilise Enum.min)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata029Test do
  use ExUnit.Case

  test "trouve le minimum" do
    assert Kata029.min([3, 1, 4, 1, 5]) == 1
    assert Kata029.min([10, 20, 5]) == 5
    assert Kata029.min([-1, -5, -3]) == -5
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(29, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
