# Kata 054: With statement
# Écris une fonction qui utilise with pour enchaîner des opérations

defmodule Kata054 do
  def divide_and_add(a, b, c) do
    # TON CODE ICI (utilise with)
    # divise a par b, puis ajoute c
    # retourne {:ok, result} ou {:error, :division_by_zero}
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata054Test do
  use ExUnit.Case

  test "divise et ajoute" do
    assert Kata054.divide_and_add(10, 2, 3) == {:ok, 8.0}
    assert Kata054.divide_and_add(10, 0, 3) == {:error, :division_by_zero}
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(54, 1)

  _ ->
    KataCelebration.fail(nil)
end
