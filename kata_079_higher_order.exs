# Kata 079: Fonction d'ordre supérieur
# Écris une fonction qui applique une fonction deux fois

defmodule Kata079 do
  def apply_twice(f, x) do
    # TON CODE ICI (applique f à x puis à nouveau au résultat)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata079Test do
  use ExUnit.Case

  test "applique deux fois" do
    increment = fn x -> x + 1 end
    assert Kata079.apply_twice(increment, 5) == 7

    double = fn x -> x * 2 end
    assert Kata079.apply_twice(double, 3) == 12
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(79, 1)

  _ ->
    KataCelebration.fail(nil)
end
