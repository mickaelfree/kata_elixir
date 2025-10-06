# Kata 057: Arguments par défaut
# Écris une fonction avec des arguments par défaut

defmodule Kata057 do
  def greet(name, greeting \\ "Hello") do
    # TON CODE ICI
    # retourne "#{greeting}, #{name}!"
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata057Test do
  use ExUnit.Case

  test "salue avec argument par défaut" do
    assert Kata057.greet("Alice") == "Hello, Alice!"
    assert Kata057.greet("Bob", "Hi") == "Hi, Bob!"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(57, 1)

  _ ->
    KataCelebration.fail(nil)
end
