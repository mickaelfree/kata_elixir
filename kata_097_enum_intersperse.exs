# Kata 097: Intercaler un élément
# Écris une fonction qui intercale un élément entre chaque élément

defmodule Kata097 do
  def intersperse(list, separator) do
    # TON CODE ICI (utilise Enum.intersperse)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata097Test do
  use ExUnit.Case

  test "intercale un élément" do
    assert Kata097.intersperse([1, 2, 3], 0) == [1, 0, 2, 0, 3]
    assert Kata097.intersperse([:a, :b], :x) == [:a, :x, :b]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(97, 1)

  _ ->
    KataCelebration.fail(nil)
end
