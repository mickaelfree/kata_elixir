# Kata 004: Nombre pair
# Écris une fonction qui vérifie si un nombre est pair

defmodule Kata004 do
  def is_even?(n) do
    (n%2=0)? =true
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 2  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata004Test do
  use ExUnit.Case

  test "vérifie si pair" do
    assert Kata004.is_even?(2) == true
    assert Kata004.is_even?(3) == false
    assert Kata004.is_even?(0) == true
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(4, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Utilise rem(n, 2) == 0")
end
