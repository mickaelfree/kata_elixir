# Kata 046: Compter par critère
# Écris une fonction qui compte les éléments par critère

defmodule Kata046 do
  def count_by(list, fun) do
    # TON CODE ICI (utilise Enum.frequencies_by)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata046Test do
  use ExUnit.Case

  test "compte par critère" do
    assert Kata046.count_by([1, 2, 3, 4, 5], fn x -> rem(x, 2) end) == %{0 => 2, 1 => 3}
    assert Kata046.count_by(["a", "bb", "ccc"], &String.length/1) == %{1 => 1, 2 => 1, 3 => 1}
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(46, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
