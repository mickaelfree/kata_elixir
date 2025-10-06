# Kata 035: Aplatir une liste
# Écris une fonction qui aplatit une liste imbriquée

defmodule Kata035 do
  def flatten(list) do
    # TON CODE ICI (utilise List.flatten)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata035Test do
  use ExUnit.Case

  test "aplatit une liste" do
    assert Kata035.flatten([1, [2, 3], [4, [5]]]) == [1, 2, 3, 4, 5]
    assert Kata035.flatten([[1, 2], [3, 4]]) == [1, 2, 3, 4]
    assert Kata035.flatten([1, 2, 3]) == [1, 2, 3]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(35, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
