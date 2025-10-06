# Kata 045: Grouper par critère
# Écris une fonction qui groupe les éléments par un critère

defmodule Kata045 do
  def group_by(list, fun) do
    # TON CODE ICI (utilise Enum.group_by)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata045Test do
  use ExUnit.Case

  test "groupe par critère" do
    assert Kata045.group_by([1, 2, 3, 4, 5], fn x -> rem(x, 2) end) == %{
      0 => [2, 4],
      1 => [1, 3, 5]
    }
    assert Kata045.group_by(["a", "bb", "ccc"], &String.length/1) == %{
      1 => ["a"],
      2 => ["bb"],
      3 => ["ccc"]
    }
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(45, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
