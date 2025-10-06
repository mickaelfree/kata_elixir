# Kata 036: Zipper deux listes
# Écris une fonction qui combine deux listes en tuples

defmodule Kata036 do
  def zip(list1, list2) do
    # TON CODE ICI (utilise Enum.zip)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata036Test do
  use ExUnit.Case

  test "zippe deux listes" do
    assert Kata036.zip([1, 2, 3], [:a, :b, :c]) == [{1, :a}, {2, :b}, {3, :c}]
    assert Kata036.zip([1, 2], [:a]) == [{1, :a}]
    assert Kata036.zip([], []) == []
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(36, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
