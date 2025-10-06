# Kata 087: Attributs de module
# Écris un module avec un attribut de module

defmodule Kata087 do
  @version "1.0.0"

  def version do
    # TON CODE ICI (retourne @version)
  end
end

Code.require_file("celebration.exs", __DIR__)

# Tests
ExUnit.start(autorun: false)
defmodule Kata087Test do
  use ExUnit.Case

  test "retourne la version" do
    assert Kata087.version() == "1.0.0"
  end
end
# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(87, 1)

  _ ->
    KataCelebration.fail(nil)
end
