# Kata 083: Pattern matching sur binaires
# Écris une fonction qui extrait les 4 premiers bytes d'une string

defmodule Kata083 do
  def first_four_bytes(binary) when byte_size(binary) >= 4 do
    # TON CODE ICI (utilise <<a, b, c, d, _rest::binary>> = binary)
  end

  def first_four_bytes(_), do: nil
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata083Test do
  use ExUnit.Case

  test "extrait les premiers bytes" do
    assert Kata083.first_four_bytes("hello") == [104, 101, 108, 108]
    assert Kata083.first_four_bytes("hi") == nil
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(83, 1)

  _ ->
    KataCelebration.fail(nil)
end
