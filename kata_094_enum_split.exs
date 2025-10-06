# Kata 094: Diviser une liste
# Écris une fonction qui divise une liste en deux à l'index n

defmodule Kata094 do
  def split(list, n) do
    # TON CODE ICI (utilise Enum.split)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata094Test do
  use ExUnit.Case

  test "divise une liste" do
    assert Kata094.split([1, 2, 3, 4, 5], 2) == {[1, 2], [3, 4, 5]}
    assert Kata094.split([1, 2, 3], 0) == {[], [1, 2, 3]}
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(94, 1)

  _ ->
    KataCelebration.fail(nil)
end
