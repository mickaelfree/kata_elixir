# Kata 056: Capture operator
# Écris une fonction qui utilise & pour capturer une fonction

defmodule Kata056 do
  def increment_all(list) do
    # TON CODE ICI (utilise &(&1 + 1))
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata056Test do
  use ExUnit.Case

  test "incrémente tous les éléments" do
    assert Kata056.increment_all([1, 2, 3]) == [2, 3, 4]
    assert Kata056.increment_all([0, 5, 10]) == [1, 6, 11]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(56, 1)

  _ ->
    KataCelebration.fail(nil)
end
