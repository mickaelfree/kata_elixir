# Kata 053: Cond statement
# Écris une fonction qui utilise cond pour classifier un nombre

defmodule Kata053 do
  def grade(score) do
    # TON CODE ICI (utilise cond)
    # >= 90: :a, >= 80: :b, >= 70: :c, >= 60: :d, < 60: :f
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata053Test do
  use ExUnit.Case

  test "calcule la note" do
    assert Kata053.grade(95) == :a
    assert Kata053.grade(85) == :b
    assert Kata053.grade(75) == :c
    assert Kata053.grade(65) == :d
    assert Kata053.grade(50) == :f
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(53, 1)

  _ ->
    KataCelebration.fail(nil)
end
