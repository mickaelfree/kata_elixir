# Kata 013: Premier élément
# Écris une fonction qui retourne le premier élément d'une liste

defmodule Kata013 do
  def first([]) do
    # TON CODE ICI
  end

  def first([head | _tail]) do
    # TON CODE ICI
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata013Test do
  use ExUnit.Case

  test "retourne le premier élément" do
    assert Kata013.first([1, 2, 3]) == 1
    assert Kata013.first([42]) == 42
    assert Kata013.first([]) == nil
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(13, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
