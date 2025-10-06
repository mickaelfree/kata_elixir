# Kata 021: Répéter une chaîne
# Écris une fonction qui répète une chaîne n fois

defmodule Kata021 do
  def repeat(str, n) do
    # TON CODE ICI (utilise String.duplicate)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata021Test do
  use ExUnit.Case

  test "répète une string" do
    assert Kata021.repeat("Hi", 3) == "HiHiHi"
    assert Kata021.repeat("x", 5) == "xxxxx"
    assert Kata021.repeat("abc", 0) == ""
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(21, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
