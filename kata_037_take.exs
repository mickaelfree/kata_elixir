# Kata 037: Prendre n éléments
# Écris une fonction qui prend les n premiers éléments d'une liste

defmodule Kata037 do
  def take(list, n) do
    # TON CODE ICI (utilise Enum.take)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata037Test do
  use ExUnit.Case

  test "prend n éléments" do
    assert Kata037.take([1, 2, 3, 4, 5], 3) == [1, 2, 3]
    assert Kata037.take([1, 2], 5) == [1, 2]
    assert Kata037.take([1, 2, 3], 0) == []
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(37, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
