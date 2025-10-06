# Kata 098: Concaténer des listes
# Écris une fonction qui concatène une liste de listes

defmodule Kata098 do
  def concat(list_of_lists) do
    # TON CODE ICI (utilise Enum.concat)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata098Test do
  use ExUnit.Case

  test "concatène des listes" do
    assert Kata098.concat([[1, 2], [3, 4], [5]]) == [1, 2, 3, 4, 5]
    assert Kata098.concat([[:a], [:b, :c]]) == [:a, :b, :c]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(98, 1)

  _ ->
    KataCelebration.fail(nil)
end
