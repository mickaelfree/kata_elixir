# Kata 092: Mélanger une liste
# Écris une fonction qui mélange aléatoirement une liste

defmodule Kata092 do
  def shuffle(list) do
    # TON CODE ICI (utilise Enum.shuffle)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata092Test do
  use ExUnit.Case

  test "mélange une liste" do
    result = Kata092.shuffle([1, 2, 3, 4, 5])
    assert length(result) == 5
    assert Enum.sort(result) == [1, 2, 3, 4, 5]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(92, 1)

  _ ->
    KataCelebration.fail(nil)
end
