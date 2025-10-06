# Kata 099: Insérer un élément
# Écris une fonction qui insère un élément à l'index n

defmodule Kata099 do
  def insert_at(list, index, element) do
    # TON CODE ICI (utilise List.insert_at)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata099Test do
  use ExUnit.Case

  test "insère un élément" do
    assert Kata099.insert_at([1, 2, 3], 1, 99) == [1, 99, 2, 3]
    assert Kata099.insert_at([1, 2], 0, 0) == [0, 1, 2]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(99, 1)

  _ ->
    KataCelebration.fail(nil)
end
