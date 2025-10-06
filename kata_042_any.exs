# Kata 042: Au moins un satisfait
# Écris une fonction qui vérifie si au moins un élément satisfait une condition

defmodule Kata042 do
  def any?(list, fun) do
    # TON CODE ICI (utilise Enum.any?)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata042Test do
  use ExUnit.Case

  test "vérifie si au moins un satisfait" do
    assert Kata042.any?([1, 2, 3], fn x -> x > 2 end) == true
    assert Kata042.any?([1, 2, 3], fn x -> x > 10 end) == false
    assert Kata042.any?([1, 3, 5], fn x -> rem(x, 2) == 0 end) == false
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(42, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
