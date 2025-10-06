# Kata 038: Supprimer n éléments
# Écris une fonction qui supprime les n premiers éléments d'une liste

defmodule Kata038 do
  def drop(list, n) do
    # TON CODE ICI (utilise Enum.drop)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata038Test do
  use ExUnit.Case

  test "supprime n éléments" do
    assert Kata038.drop([1, 2, 3, 4, 5], 2) == [3, 4, 5]
    assert Kata038.drop([1, 2], 5) == []
    assert Kata038.drop([1, 2, 3], 0) == [1, 2, 3]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(38, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
