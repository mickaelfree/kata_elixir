# Kata 091: Accès par index
# Écris une fonction qui retourne l'élément à l'index n

defmodule Kata091 do
  def at(list, index) do
    # TON CODE ICI (utilise Enum.at)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata091Test do
  use ExUnit.Case

  test "accède par index" do
    assert Kata091.at([1, 2, 3, 4], 2) == 3
    assert Kata091.at([1, 2, 3], 10) == nil
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(91, 1)

  _ ->
    KataCelebration.fail(nil)
end
