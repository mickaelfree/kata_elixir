# Kata 086: Timestamp Unix
# Écris une fonction qui retourne le timestamp Unix actuel

defmodule Kata086 do
  def unix_timestamp do
    # TON CODE ICI (utilise System.system_time(:second))
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata086Test do
  use ExUnit.Case

  test "génère un timestamp" do
    result = Kata086.unix_timestamp()
    assert is_integer(result)
    assert result > 1_600_000_000
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(86, 1)

  _ ->
    KataCelebration.fail(nil)
end
