# Kata 028: Produit d'une liste
# Écris une fonction qui calcule le produit de tous les éléments

defmodule Kata028 do
  def product(list) do
    # TON CODE ICI (utilise Enum.reduce)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata028Test do
  use ExUnit.Case

  test "calcule le produit" do
    assert Kata028.product([1, 2, 3, 4]) == 24
    assert Kata028.product([2, 5]) == 10
    assert Kata028.product([5]) == 5
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(28, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
