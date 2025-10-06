# Kata 006: Valeur absolue
# Écris une fonction qui retourne la valeur absolue d'un nombre

defmodule Kata006 do
  def abs(n) do
    # TON CODE ICI
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata006Test do
  use ExUnit.Case

  test "retourne la valeur absolue" do
    assert Kata006.abs(-5) == 5
    assert Kata006.abs(3) == 3
    assert Kata006.abs(0) == 0
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(6, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
