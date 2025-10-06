# Kata 081: Composition de fonctions
# Écris une fonction qui compose deux fonctions

defmodule Kata081 do
  def compose(f, g) do
    # TON CODE ICI (retourne fn x -> f.(g.(x)) end)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata081Test do
  use ExUnit.Case

  test "compose des fonctions" do
    double = fn x -> x * 2 end
    increment = fn x -> x + 1 end

    f = Kata081.compose(double, increment)
    assert f.(5) == 12  # (5 + 1) * 2
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(81, 1)

  _ ->
    KataCelebration.fail(nil)
end
