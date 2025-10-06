# Kata 049: Accéder à une valeur imbriquée
# Écris une fonction qui récupère une valeur dans une structure imbriquée

defmodule Kata049 do
  def get_nested(data, keys) do
    # TON CODE ICI (utilise get_in)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata049Test do
  use ExUnit.Case

  test "récupère une valeur imbriquée" do
    data = %{user: %{name: "Alice", age: 30}}
    assert Kata049.get_nested(data, [:user, :name]) == "Alice"
    assert Kata049.get_nested(data, [:user, :age]) == 30
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(49, 1, start_time, attempts)

  _ ->
KataCelebration.fail(nil)
end
