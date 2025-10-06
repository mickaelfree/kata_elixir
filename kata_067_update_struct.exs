# Kata 067: Mettre à jour une struct
# Écris une fonction qui met à jour l'âge d'un user

defmodule User do
  defstruct name: "", age: 0
end

defmodule Kata067 do
  def update_age(user, new_age) do
    # TON CODE ICI (utilise %{user | age: new_age})
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata067Test do
  use ExUnit.Case

  test "met à jour l'âge" do
    user = %User{name: "Alice", age: 30}
    updated = Kata067.update_age(user, 31)
    assert updated.age == 31
    assert updated.name == "Alice"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(67, 1)

  _ ->
    KataCelebration.fail(nil)
end
