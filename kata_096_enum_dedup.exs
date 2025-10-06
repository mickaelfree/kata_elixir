# Kata 096: Dédupliquer les éléments consécutifs
# Écris une fonction qui enlève les doublons consécutifs

defmodule Kata096 do
  def dedup(list) do
    # TON CODE ICI (utilise Enum.dedup)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata096Test do
  use ExUnit.Case

  test "déduplique" do
    assert Kata096.dedup([1, 1, 2, 2, 3, 3, 3]) == [1, 2, 3]
    assert Kata096.dedup([1, 2, 1, 2]) == [1, 2, 1, 2]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(96, 1)

  _ ->
    KataCelebration.fail(nil)
end
