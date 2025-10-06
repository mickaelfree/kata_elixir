# Kata 027: Filtrer les positifs
# Écris une fonction qui garde seulement les nombres positifs

defmodule Kata027 do
  def filter_positive(list) do
    # TON CODE ICI (utilise Enum.filter)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata027Test do
  use ExUnit.Case

  test "filtre les positifs" do
    assert Kata027.filter_positive([1, -2, 3, -4, 5]) == [1, 3, 5]
    assert Kata027.filter_positive([-1, -2, -3]) == []
    assert Kata027.filter_positive([1, 2, 3]) == [1, 2, 3]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(27, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
