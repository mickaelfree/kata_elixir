# Kata 062: List comprehension
# Écris une fonction qui utilise une comprehension pour filtrer et transformer

defmodule Kata062 do
  def squares_of_evens(list) do
    # TON CODE ICI (utilise for)
    # retourne les carrés des nombres pairs
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata062Test do
  use ExUnit.Case

  test "carrés des pairs" do
    assert Kata062.squares_of_evens([1, 2, 3, 4, 5]) == [4, 16]
    assert Kata062.squares_of_evens([1, 3, 5]) == []
    assert Kata062.squares_of_evens([2, 4, 6]) == [4, 16, 36]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(62, 1)

  _ ->
    KataCelebration.fail("for x <- list, rem(x, 2) == 0, do: x * x")
end
