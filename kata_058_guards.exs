# Kata 058: Guards
# Écris une fonction avec des guards pour vérifier le type

defmodule Kata058 do
  def type_of(x) when is_integer(x), do: :integer
  def type_of(x) when is_float(x), do: :float
  def type_of(x) when is_binary(x), do: :string
  def type_of(x) when is_atom(x), do: :atom
  def type_of(_), do: :unknown

  # Utilise la fonction ci-dessus
  def check_type(value) do
    # TON CODE ICI
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata058Test do
  use ExUnit.Case

  test "vérifie le type" do
    assert Kata058.check_type(42) == :integer
    assert Kata058.check_type(3.14) == :float
    assert Kata058.check_type("hello") == :string
    assert Kata058.check_type(:ok) == :atom
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(58, 1)

  _ ->
    KataCelebration.fail(nil)
end
