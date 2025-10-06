# Kata 066: Structs
# Écris un module avec une struct et une fonction pour créer une instance

defmodule User do
  defstruct name: "", age: 0
end

defmodule Kata066 do
  def create_user(name, age) do
    # TON CODE ICI (crée un %User{})
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata066Test do
  use ExUnit.Case

  test "crée un user" do
    user = Kata066.create_user("Alice", 30)
    assert user.name == "Alice"
    assert user.age == 30
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(66, 1)

  _ ->
    KataCelebration.fail(nil)
end
