# Kata 024: Commence par
# Écris une fonction qui vérifie si une chaîne commence par un préfixe

defmodule Kata024 do
  def starts_with?(str, prefix) do
    # TON CODE ICI (utilise String.starts_with?)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata024Test do
  use ExUnit.Case

  test "vérifie si commence par" do
    assert Kata024.starts_with?("hello", "he") == true
    assert Kata024.starts_with?("world", "wo") == true
    assert Kata024.starts_with?("test", "abc") == false
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(24, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
