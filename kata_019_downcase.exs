# Kata 019: Minuscules
# Écris une fonction qui convertit une chaîne en minuscules

defmodule Kata019 do
  def downcase(str) do
    # TON CODE ICI (utilise String.downcase)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata019Test do
  use ExUnit.Case

  test "convertit en minuscules" do
    assert Kata019.downcase("HELLO") == "hello"
    assert Kata019.downcase("Elixir") == "elixir"
    assert Kata019.downcase("") == ""
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(19, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
