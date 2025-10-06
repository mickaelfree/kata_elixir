# Kata 065: Keyword list
# Écris une fonction qui extrait une valeur d'une keyword list

defmodule Kata065 do
  def get_option(opts, key, default \\ nil) do
    # TON CODE ICI (utilise Keyword.get)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata065Test do
  use ExUnit.Case

  test "récupère une option" do
    opts = [name: "Alice", age: 30]
    assert Kata065.get_option(opts, :name) == "Alice"
    assert Kata065.get_option(opts, :city, "Paris") == "Paris"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(65, 1)

  _ ->
    KataCelebration.fail(nil)
end
