# Kata 051: Pattern matching avec tuples
# Écris une fonction qui extrait les valeurs d'un tuple {status, value}

defmodule Kata051 do
  def extract({:ok, value}), do: value
  def extract({:error, _reason}), do: nil

  # Utilise la fonction ci-dessus
  def get_value(tuple) do
    # TON CODE ICI
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata051Test do
  use ExUnit.Case

  test "extrait les valeurs" do
    assert Kata051.get_value({:ok, 42}) == 42
    assert Kata051.get_value({:error, "failed"}) == nil
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(51, 1)

  _ ->
    KataCelebration.fail(nil)
end
