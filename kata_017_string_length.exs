# Kata 017: Longueur d'une string
# Écris une fonction qui retourne la longueur d'une chaîne

defmodule Kata017 do
  def string_length(str) do
    # TON CODE ICI (utilise String.length)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata017Test do
  use ExUnit.Case

  test "calcule la longueur d'une string" do
    assert Kata017.string_length("hello") == 5
    assert Kata017.string_length("") == 0
    assert Kata017.string_length("Elixir") == 6
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(17, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
