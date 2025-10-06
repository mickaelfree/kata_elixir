# Kata 080: Application partielle
# Écris une fonction qui crée une fonction d'addition partielle

defmodule Kata080 do
  def add(a, b), do: a + b

  def add_five do
    # TON CODE ICI (utilise &add(5, &1))
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata080Test do
  use ExUnit.Case

  test "addition partielle" do
    add_five = Kata080.add_five()
    assert add_five.(3) == 8
    assert add_five.(10) == 15
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(80, 1)

  _ ->
    KataCelebration.fail(nil)
end
