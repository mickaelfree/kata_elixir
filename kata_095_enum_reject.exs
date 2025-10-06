# Kata 095: Rejeter des éléments
# Écris une fonction qui rejette les éléments satisfaisant une condition

defmodule Kata095 do
  def reject_evens(list) do
    # TON CODE ICI (utilise Enum.reject)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata095Test do
  use ExUnit.Case

  test "rejette les pairs" do
    assert Kata095.reject_evens([1, 2, 3, 4, 5]) == [1, 3, 5]
    assert Kata095.reject_evens([2, 4, 6]) == []
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(95, 1)

  _ ->
    KataCelebration.fail(nil)
end
