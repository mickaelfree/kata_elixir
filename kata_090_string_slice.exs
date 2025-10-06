# Kata 090: Découper une string
# Écris une fonction qui extrait une sous-chaîne

defmodule Kata090 do
  def slice(str, start, length) do
    # TON CODE ICI (utilise String.slice)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata090Test do
  use ExUnit.Case

  test "découpe une string" do
    assert Kata090.slice("hello", 1, 3) == "ell"
    assert Kata090.slice("world", 0, 2) == "wo"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(90, 1)

  _ ->
    KataCelebration.fail(nil)
end
