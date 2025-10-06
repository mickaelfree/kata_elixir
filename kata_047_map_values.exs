# Kata 047: Transformer les valeurs d'une map
# Écris une fonction qui transforme toutes les valeurs d'une map

defmodule Kata047 do
  def map_values(map, fun) do
    # TON CODE ICI (utilise Map.new avec Enum.map)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata047Test do
  use ExUnit.Case

  test "transforme les valeurs" do
    assert Kata047.map_values(%{a: 1, b: 2}, fn v -> v * 2 end) == %{a: 2, b: 4}
    assert Kata047.map_values(%{x: 5}, fn v -> v + 1 end) == %{x: 6}
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(47, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
