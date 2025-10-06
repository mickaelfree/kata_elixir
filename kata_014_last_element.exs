# Kata 014: Dernier élément
# Écris une fonction qui retourne le dernier élément d'une liste

defmodule Kata014 do
  def last(list) do
    # TON CODE ICI (utilise List.last ou récursion)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata014Test do
  use ExUnit.Case

  test "retourne le dernier élément" do
    assert Kata014.last([1, 2, 3]) == 3
    assert Kata014.last([42]) == 42
    assert Kata014.last([]) == nil
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(14, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
