# Kata 020: Concaténation
# Écris une fonction qui concatène deux chaînes

defmodule Kata020 do
  def concat(str1, str2) do
    # TON CODE ICI (utilise <>)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata020Test do
  use ExUnit.Case

  test "concatène deux strings" do
    assert Kata020.concat("Hello", " World") == "Hello World"
    assert Kata020.concat("", "test") == "test"
    assert Kata020.concat("foo", "bar") == "foobar"
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(20, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
