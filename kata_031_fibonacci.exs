# Kata 031: Fibonacci
# Écris une fonction qui calcule le n-ième nombre de Fibonacci

defmodule Kata031 do
  def fib(0), do: 0
  def fib(1), do: 1

  def fib(n) do
    # TON CODE ICI (récursion)
  end
end
Code.require_file("celebration.exs", __DIR__)

# Démarre le timer
start_time = KataCelebration.start_timer()
attempts = 1  # Incrémente à chaque fois que tu testes!

# Tests
ExUnit.start(autorun: false)
defmodule Kata031Test do
  use ExUnit.Case

  test "calcule Fibonacci" do
    assert Kata031.fib(0) == 0
    assert Kata031.fib(1) == 1
    assert Kata031.fib(5) == 5
    assert Kata031.fib(10) == 55
  end
end

# Lance les tests et affiche la célébration
case ExUnit.run() do
  %{failures: 0} ->
    KataCelebration.celebrate(31, 1, start_time, attempts)

  _ ->
KataCelebration.fail("fib(n-1) + fib(n-2)")
end
