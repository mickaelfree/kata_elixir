# Kata 018: Majuscules
# Écris une fonction qui convertit une chaîne en majuscules

defmodule Kata018 do
  def upcase(str) do
    # TON CODE ICI (utilise String.upcase)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata018Test do
  use ExUnit.Case

  test "convertit en majuscules" do
    assert Kata018.upcase("hello") == "HELLO"
    assert Kata018.upcase("Elixir") == "ELIXIR"
    assert Kata018.upcase("") == ""
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(18, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
