# Kata 074: Enum.into
# Écris une fonction qui convertit une liste en MapSet

defmodule Kata074 do
  def to_set(list) do
    # TON CODE ICI (utilise Enum.into avec MapSet.new)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata074Test do
  use ExUnit.Case

  test "convertit en MapSet" do
    result = Kata074.to_set([1, 2, 2, 3, 3, 3])
    assert MapSet.equal?(result, MapSet.new([1, 2, 3]))
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(74, 1)

  _ ->
    KataCelebration.fail(nil)
end
