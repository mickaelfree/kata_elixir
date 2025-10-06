# Kata 073: Reduce avec accumulateur complexe
# Écris une fonction qui compte les occurrences de chaque élément

defmodule Kata073 do
  def count_occurrences(list) do
    # TON CODE ICI (utilise Enum.reduce avec une map comme acc)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata073Test do
  use ExUnit.Case

  test "compte les occurrences" do
    assert Kata073.count_occurrences([1, 2, 2, 3, 3, 3]) == %{1 => 1, 2 => 2, 3 => 3}
    assert Kata073.count_occurrences([:a, :a, :b]) == %{a: 2, b: 1}
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(73, 1)

  _ ->
    KataCelebration.fail(nil)
end
