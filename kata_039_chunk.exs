# Kata 039: Découper en morceaux
# Écris une fonction qui découpe une liste en morceaux de taille n

defmodule Kata039 do
  def chunk(list, n) do
    # TON CODE ICI (utilise Enum.chunk_every)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata039Test do
  use ExUnit.Case

  test "découpe en morceaux" do
    assert Kata039.chunk([1, 2, 3, 4, 5, 6], 2) == [[1, 2], [3, 4], [5, 6]]
    assert Kata039.chunk([1, 2, 3, 4, 5], 3) == [[1, 2, 3], [4, 5]]
    assert Kata039.chunk([1, 2], 5) == [[1, 2]]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(39, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
