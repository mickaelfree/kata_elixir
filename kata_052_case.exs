# Kata 052: Case statement
# Écris une fonction qui utilise case pour classifier un nombre

defmodule Kata052 do
  def classify(n) do
    # TON CODE ICI (utilise case)
    # retourne :positive, :negative, ou :zero
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata052Test do
  use ExUnit.Case

  test "classifie un nombre" do
    assert Kata052.classify(5) == :positive
    assert Kata052.classify(-3) == :negative
    assert Kata052.classify(0) == :zero
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(52, 1)

  _ ->
    KataCelebration.fail(nil)
end
