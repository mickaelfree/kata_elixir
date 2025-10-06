# Kata 040: Trouver un élément
# Écris une fonction qui trouve le premier élément satisfaisant une condition

defmodule Kata040 do
  def find(list, fun) do
    # TON CODE ICI (utilise Enum.find)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata040Test do
  use ExUnit.Case

  test "trouve un élément" do
    assert Kata040.find([1, 2, 3, 4], fn x -> x > 2 end) == 3
    assert Kata040.find([1, 2, 3], fn x -> x > 10 end) == nil
    assert Kata040.find([2, 4, 6], fn x -> rem(x, 2) == 0 end) == 2
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(40, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
