# Kata 085: Interop Erlang
# Écris une fonction qui utilise un module Erlang

defmodule Kata085 do
  def random_uniform(n) do
    # TON CODE ICI (utilise :rand.uniform(n))
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata085Test do
  use ExUnit.Case

  test "génère un nombre aléatoire" do
    result = Kata085.random_uniform(10)
    assert is_integer(result)
    assert result >= 1 and result <= 10
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(85, 1)

  _ ->
    KataCelebration.fail(nil)
end
