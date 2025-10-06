# Kata 078: Fonctions anonymes
# Écris une fonction qui retourne une fonction anonyme

defmodule Kata078 do
  def multiplier(n) do
    # TON CODE ICI (retourne fn x -> x * n end)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata078Test do
  use ExUnit.Case

  test "crée un multiplicateur" do
    times_two = Kata078.multiplier(2)
    assert times_two.(5) == 10
    assert times_two.(3) == 6
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(78, 1)

  _ ->
    KataCelebration.fail(nil)
end
