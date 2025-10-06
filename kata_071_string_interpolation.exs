# Kata 071: Interpolation de strings
# Écris une fonction qui utilise l'interpolation

defmodule Kata071 do
  def format_person(name, age) do
    # TON CODE ICI (utilise "#{}")
    # retourne "Name: X, Age: Y"
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata071Test do
  use ExUnit.Case

  test "formate une personne" do
    assert Kata071.format_person("Alice", 30) == "Name: Alice, Age: 30"
    assert Kata071.format_person("Bob", 25) == "Name: Bob, Age: 25"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(71, 1)

  _ ->
    KataCelebration.fail(nil)
end
