# Kata 022: Diviser une chaîne
# Écris une fonction qui divise une chaîne par un séparateur

defmodule Kata022 do
  def split(str, separator) do
    # TON CODE ICI (utilise String.split)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata022Test do
  use ExUnit.Case

  test "divise une string" do
    assert Kata022.split("a,b,c", ",") == ["a", "b", "c"]
    assert Kata022.split("hello world", " ") == ["hello", "world"]
    assert Kata022.split("test", ",") == ["test"]
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(22, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
