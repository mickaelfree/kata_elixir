# Kata 064: Map depuis une liste
# Écris une fonction qui convertit une liste de tuples en map

defmodule Kata064 do
  def to_map(list) do
    # TON CODE ICI (utilise Map.new ou Enum.into)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata064Test do
  use ExUnit.Case

  test "convertit en map" do
    assert Kata064.to_map([{:a, 1}, {:b, 2}]) == %{a: 1, b: 2}
    assert Kata064.to_map([{:x, 10}]) == %{x: 10}
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(64, 1)

  _ ->
    KataCelebration.fail(nil)
end
