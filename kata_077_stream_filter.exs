# Kata 077: Stream avec filtrage
# Écris une fonction qui génère les n premiers nombres pairs

defmodule Kata077 do
  def first_evens(n) do
    # TON CODE ICI (utilise Stream.iterate, Stream.filter, Enum.take)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata077Test do
  use ExUnit.Case

  test "premiers pairs" do
    assert Kata077.first_evens(5) == [2, 4, 6, 8, 10]
    assert Kata077.first_evens(3) == [2, 4, 6]
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(77, 1)

  _ ->
    KataCelebration.fail(nil)
end
