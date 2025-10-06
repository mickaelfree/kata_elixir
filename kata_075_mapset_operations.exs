# Kata 075: Opérations sur MapSet
# Écris une fonction qui retourne l'intersection de deux sets

defmodule Kata075 do
  def intersection(set1, set2) do
    # TON CODE ICI (utilise MapSet.intersection)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata075Test do
  use ExUnit.Case

  test "intersection de deux sets" do
    set1 = MapSet.new([1, 2, 3])
    set2 = MapSet.new([2, 3, 4])
    result = Kata075.intersection(set1, set2)
    assert MapSet.equal?(result, MapSet.new([2, 3]))
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(75, 1)

  _ ->
    KataCelebration.fail(nil)
end
