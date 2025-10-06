# Kata 015: Contient un élément
# Écris une fonction qui vérifie si une liste contient un élément

defmodule Kata015 do
  def contains?(list, element) do
    # TON CODE ICI (utilise Enum.member?)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata015Test do
  use ExUnit.Case

  test "vérifie si contient l'élément" do
    assert Kata015.contains?([1, 2, 3], 2) == true
    assert Kata015.contains?([1, 2, 3], 5) == false
    assert Kata015.contains?([], 1) == false
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(15, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
