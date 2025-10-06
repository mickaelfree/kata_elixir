# Kata 082: Enum.scan
# Écris une fonction qui calcule les sommes cumulatives

defmodule Kata082 do
  def cumulative_sum(list) do
    # TON CODE ICI (utilise Enum.scan)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata082Test do
  use ExUnit.Case

  test "sommes cumulatives" do
    assert Kata082.cumulative_sum([1, 2, 3, 4]) == [1, 3, 6, 10]
    assert Kata082.cumulative_sum([5, 10, 15]) == [5, 15, 30]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(82, 1)

  _ ->
    KataCelebration.fail(nil)
end
