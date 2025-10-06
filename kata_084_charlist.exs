# Kata 084: Charlists
# Écris une fonction qui convertit une string en charlist

defmodule Kata084 do
  def to_charlist(str) do
    # TON CODE ICI (utilise String.to_charlist)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata084Test do
  use ExUnit.Case

  test "convertit en charlist" do
    assert Kata084.to_charlist("ABC") == [65, 66, 67]
    assert Kata084.to_charlist("Hi") == [72, 105]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(84, 1)

  _ ->
    KataCelebration.fail(nil)
end
