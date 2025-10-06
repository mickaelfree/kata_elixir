# Kata 025: Finit par
# Écris une fonction qui vérifie si une chaîne finit par un suffixe

defmodule Kata025 do
  def ends_with?(str, suffix) do
    # TON CODE ICI (utilise String.ends_with?)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata025Test do
  use ExUnit.Case

  test "vérifie si finit par" do
    assert Kata025.ends_with?("hello", "lo") == true
    assert Kata025.ends_with?("world", "ld") == true
    assert Kata025.ends_with?("test", "abc") == false
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(25, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
