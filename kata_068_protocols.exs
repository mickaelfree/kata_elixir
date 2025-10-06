# Kata 068: Protocols basiques
# Implémente le protocol String.Chars pour une struct

defmodule Circle do
  defstruct radius: 0
end

defimpl String.Chars, for: Circle do
  def to_string(circle) do
    # TON CODE ICI
    # retourne "Circle with radius: X"
  end
end

defmodule Kata068 do
  def display(circle) do
    to_string(circle)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata068Test do
  use ExUnit.Case

  test "affiche un cercle" do
    circle = %Circle{radius: 5}
    assert Kata068.display(circle) == "Circle with radius: 5"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(68, 1)

  _ ->
    KataCelebration.fail(nil)
end
