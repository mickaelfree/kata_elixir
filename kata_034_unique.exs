# Kata 034: Éléments uniques
# Écris une fonction qui retourne les éléments uniques d'une liste

defmodule Kata034 do
  def unique(list) do
    # TON CODE ICI (utilise Enum.uniq)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata034Test do
  use ExUnit.Case

  test "retourne les uniques" do
    assert Kata034.unique([1, 2, 2, 3, 3, 3]) == [1, 2, 3]
    assert Kata034.unique([1, 1, 1]) == [1]
    assert Kata034.unique([1, 2, 3]) == [1, 2, 3]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(34, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
