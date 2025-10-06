# Kata 012: Filtrer les pairs
# Écris une fonction qui garde seulement les nombres pairs

defmodule Kata012 do
  def filter_even(list) do
    # TON CODE ICI (utilise Enum.filter)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata012Test do
  use ExUnit.Case

  test "filtre les pairs" do
    assert Kata012.filter_even([1, 2, 3, 4, 5]) == [2, 4]
    assert Kata012.filter_even([1, 3, 5]) == []
    assert Kata012.filter_even([2, 4, 6]) == [2, 4, 6]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(12, 1, start_time, attempts)

  _ ->
KataCelebration.fail("Utilise Enum.filter avec fn x -> rem(x, 2) == 0 end")
end
