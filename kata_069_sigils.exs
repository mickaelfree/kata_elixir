# Kata 069: Sigils
# Écris une fonction qui utilise des sigils pour manipuler des strings

defmodule Kata069 do
  def word_count(text) do
    # TON CODE ICI (utilise ~w pour splitter)
    # retourne le nombre de mots
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata069Test do
  use ExUnit.Case

  test "compte les mots" do
    assert Kata069.word_count("hello world") == 2
    assert Kata069.word_count("one two three") == 3
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(69, 1)

  _ ->
    KataCelebration.fail(nil)
end
