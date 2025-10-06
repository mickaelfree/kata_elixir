# Kata 088: Trim de strings
# Écris une fonction qui enlève les espaces au début et à la fin

defmodule Kata088 do
  def trim(str) do
    # TON CODE ICI (utilise String.trim)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata088Test do
  use ExUnit.Case

  test "enlève les espaces" do
    assert Kata088.trim("  hello  ") == "hello"
    assert Kata088.trim("world   ") == "world"
    assert Kata088.trim("   test") == "test"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(88, 1)

  _ ->
    KataCelebration.fail(nil)
end
