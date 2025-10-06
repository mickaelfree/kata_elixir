# Kata 033: Palindrome
# Écris une fonction qui vérifie si une chaîne est un palindrome

defmodule Kata033 do
  def palindrome?(str) do
    # TON CODE ICI
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata033Test do
  use ExUnit.Case

  test "vérifie si palindrome" do
    assert Kata033.palindrome?("radar") == true
    assert Kata033.palindrome?("hello") == false
    assert Kata033.palindrome?("level") == true
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(33, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Compare la string avec son inverse")
end
