# Kata 060: Récursion - Compte à rebours
# Écris une fonction récursive qui génère une liste de n à 0

defmodule Kata060 do
  def countdown(0), do: [0]

  def countdown(n) do
    # TON CODE ICI
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata060Test do
  use ExUnit.Case

  test "compte à rebours" do
    assert Kata060.countdown(5) == [5, 4, 3, 2, 1, 0]
    assert Kata060.countdown(3) == [3, 2, 1, 0]
    assert Kata060.countdown(0) == [0]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(60, 1)

  _ ->
    KataCelebration.fail(nil)
end
