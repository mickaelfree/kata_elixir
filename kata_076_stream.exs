# Kata 076: Streams
# Écris une fonction qui utilise Stream pour générer les 10 premiers carrés

defmodule Kata076 do
  def first_squares(n) do
    # TON CODE ICI (utilise Stream.map et Enum.take)
    # génère un stream infini puis prend n éléments
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata076Test do
  use ExUnit.Case

  test "premiers carrés" do
    assert Kata076.first_squares(5) == [1, 4, 9, 16, 25]
    assert Kata076.first_squares(3) == [1, 4, 9]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(76, 1)

  _ ->
    KataCelebration.fail(nil)
end
