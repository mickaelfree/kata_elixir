# Kata 059: Fonctions multi-clauses
# Écris une fonction avec plusieurs clauses pour calculer le prix

defmodule Kata059 do
  def price(:coffee), do: 3.50
  def price(:tea), do: 2.50
  def price(:juice), do: 4.00
  def price(_), do: 0.0

  # Utilise la fonction ci-dessus
  def calculate_price(item) do
    # TON CODE ICI
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata059Test do
  use ExUnit.Case

  test "calcule le prix" do
    assert Kata059.calculate_price(:coffee) == 3.50
    assert Kata059.calculate_price(:tea) == 2.50
    assert Kata059.calculate_price(:water) == 0.0
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(59, 1)

  _ ->
    KataCelebration.fail(nil)
end
