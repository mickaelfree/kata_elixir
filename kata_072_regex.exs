# Kata 072: Regex basique
# Écris une fonction qui vérifie si une string contient un email

defmodule Kata072 do
  def contains_email?(str) do
    # TON CODE ICI (utilise Regex.match? avec ~r//)
    # pattern simple: \S+@\S+\.\S+
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata072Test do
  use ExUnit.Case

  test "vérifie si contient un email" do
    assert Kata072.contains_email?("Contact: test@example.com") == true
    assert Kata072.contains_email?("No email here") == false
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(72, 1)

  _ ->
    KataCelebration.fail(nil)
end
