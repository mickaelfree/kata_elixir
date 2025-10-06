# Kata 070: Try/Rescue
# Écris une fonction qui gère les erreurs avec try/rescue

defmodule Kata070 do
  def safe_divide(a, b) do
    # TON CODE ICI (utilise try/rescue)
    # retourne {:ok, result} ou {:error, :division_by_zero}
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata070Test do
  use ExUnit.Case

  test "division sécurisée" do
    assert Kata070.safe_divide(10, 2) == {:ok, 5.0}
    assert Kata070.safe_divide(10, 0) == {:error, :division_by_zero}
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(70, 1)

  _ ->
    KataCelebration.fail(nil)
end
