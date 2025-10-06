# Kata 032: Compter les voyelles
# Écris une fonction qui compte les voyelles dans une chaîne

defmodule Kata032 do
  def count_vowels(str) do
    # TON CODE ICI (utilise String.graphemes et Enum.count)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata032Test do
  use ExUnit.Case

  test "compte les voyelles" do
    assert Kata032.count_vowels("hello") == 2
    assert Kata032.count_vowels("AEIOU") == 5
    assert Kata032.count_vowels("xyz") == 0
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(32, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
