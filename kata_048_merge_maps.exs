# Kata 048: Fusionner deux maps
# Écris une fonction qui fusionne deux maps

defmodule Kata048 do
  def merge(map1, map2) do
    # TON CODE ICI (utilise Map.merge)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata048Test do
  use ExUnit.Case

  test "fusionne deux maps" do
    assert Kata048.merge(%{a: 1, b: 2}, %{c: 3}) == %{a: 1, b: 2, c: 3}
    assert Kata048.merge(%{a: 1}, %{a: 2}) == %{a: 2}
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(48, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
