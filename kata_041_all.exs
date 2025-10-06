# Kata 041: Tous satisfont
# Écris une fonction qui vérifie si tous les éléments satisfont une condition

defmodule Kata041 do
  def all?(list, fun) do
    # TON CODE ICI (utilise Enum.all?)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata041Test do
  use ExUnit.Case

  test "vérifie si tous satisfont" do
    assert Kata041.all?([2, 4, 6], fn x -> rem(x, 2) == 0 end) == true
    assert Kata041.all?([1, 2, 3], fn x -> x > 0 end) == true
    assert Kata041.all?([1, 2, 3], fn x -> x > 2 end) == false
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(41, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
