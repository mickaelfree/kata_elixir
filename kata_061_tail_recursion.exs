# Kata 061: Récursion terminale
# Écris une fonction tail-recursive pour sommer une liste

defmodule Kata061 do
  def sum(list), do: sum(list, 0)

  defp sum([], acc), do: acc

  defp sum([head | tail], acc) do
    # TON CODE ICI
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata061Test do
  use ExUnit.Case

  test "somme avec tail recursion" do
    assert Kata061.sum([1, 2, 3, 4]) == 10
    assert Kata061.sum([]) == 0
    assert Kata061.sum([5]) == 5
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(61, 1)

  _ ->
    KataCelebration.fail(nil)
end
