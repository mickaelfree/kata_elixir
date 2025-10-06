# Kata 001: Hello World
# Écris une fonction qui retourne "Hello, World!"

Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

defmodule Kata001 do
  def hello do
  "Hello, World!"
  end
end

# Tests
ExUnit.start(autorun: false)

defmodule Kata001Test do
  use ExUnit.Case

  test "retourne Hello, World!" do
    assert Kata001.hello() == "Hello, World!"
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(1, 1, start_time, attempts)

  _ ->
    KataCelebration.fail("Retourne la string \"Hello, World!\"")
end
