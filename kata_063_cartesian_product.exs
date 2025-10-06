# Kata 063: Produit cartésien
# Écris une fonction qui génère le produit cartésien de deux listes

defmodule Kata063 do
  def cartesian(list1, list2) do
    # TON CODE ICI (utilise for avec deux générateurs)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata063Test do
  use ExUnit.Case

  test "produit cartésien" do
    assert Kata063.cartesian([1, 2], [:a, :b]) == [{1, :a}, {1, :b}, {2, :a}, {2, :b}]
    assert Kata063.cartesian([1], [2]) == [{1, 2}]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(63, 1)

  _ ->
    KataCelebration.fail(nil)
end
