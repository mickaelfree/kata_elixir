# Kata 055: Pipe operator
# Écris une fonction qui utilise |> pour enchaîner des transformations

defmodule Kata055 do
  def transform(str) do
    # TON CODE ICI (utilise |>)
    # downcase -> split par " " -> reverse -> join avec "-"
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata055Test do
  use ExUnit.Case

  test "transforme une string" do
    assert Kata055.transform("Hello World") == "world-hello"
    assert Kata055.transform("Elixir Is Great") == "great-is-elixir"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(55, 1)

  _ ->
    KataCelebration.fail(nil)
end
