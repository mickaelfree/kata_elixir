# Kata 100: Supprimer un élément
# Écris une fonction qui supprime l'élément à l'index n

defmodule Kata100 do
  def delete_at(list, index) do
    # TON CODE ICI (utilise List.delete_at)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata100Test do
  use ExUnit.Case

  test "supprime un élément" do
    assert Kata100.delete_at([1, 2, 3, 4], 2) == [1, 2, 4]
    assert Kata100.delete_at([1, 2], 0) == [2]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(100, 1)

  _ ->
    KataCelebration.fail(nil)
end
