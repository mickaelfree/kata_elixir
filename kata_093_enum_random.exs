# Kata 093: Élément aléatoire
# Écris une fonction qui retourne un élément aléatoire d'une liste

defmodule Kata093 do
  def random(list) do
    # TON CODE ICI (utilise Enum.random)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata093Test do
  use ExUnit.Case

  test "retourne un élément aléatoire" do
    list = [1, 2, 3, 4, 5]
    result = Kata093.random(list)
    assert result in list
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(93, 1)

  _ ->
    KataCelebration.fail(nil)
end
