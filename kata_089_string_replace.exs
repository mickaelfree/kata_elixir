# Kata 089: Remplacement dans une string
# Écris une fonction qui remplace toutes les occurrences

defmodule Kata089 do
  def replace_all(str, pattern, replacement) do
    # TON CODE ICI (utilise String.replace)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata089Test do
  use ExUnit.Case

  test "remplace toutes les occurrences" do
    assert Kata089.replace_all("hello world", "l", "L") == "heLLo worLd"
    assert Kata089.replace_all("aaa", "a", "b") == "bbb"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(89, 1)

  _ ->
    KataCelebration.fail(nil)
end
