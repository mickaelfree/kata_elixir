# Kata 023: Joindre une liste
# Écris une fonction qui joint une liste de strings avec un séparateur

defmodule Kata023 do
  def join(list, separator) do
    # TON CODE ICI (utilise Enum.join)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata023Test do
  use ExUnit.Case

  test "joint une liste" do
    assert Kata023.join(["a", "b", "c"], ",") == "a,b,c"
    assert Kata023.join(["hello", "world"], " ") == "hello world"
    assert Kata023.join(["test"], "-") == "test"
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(23, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
