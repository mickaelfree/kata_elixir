# Kata 050: Modifier une valeur imbriquée
# Écris une fonction qui modifie une valeur dans une structure imbriquée

defmodule Kata050 do
  def put_nested(data, keys, value) do
    # TON CODE ICI (utilise put_in)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata050Test do
  use ExUnit.Case

  test "modifie une valeur imbriquée" do
    data = %{user: %{name: "Alice", age: 30}}
    result = Kata050.put_nested(data, [:user, :age], 31)
    assert result == %{user: %{name: "Alice", age: 31}}
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(50, 1)

  _ ->
    KataCelebration.fail(nil)
end
