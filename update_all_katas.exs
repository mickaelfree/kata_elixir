#!/usr/bin/env elixir

IO.puts("🔄 Mise à jour de tous les katas avec le système de célébration...\n")

hints = %{
  1 => "Retourne la string \"Hello, World!\"",
  2 => "Utilise l'opérateur +",
  3 => "Utilise l'opérateur *",
  4 => "Utilise rem(n, 2) == 0",
  5 => "Utilise if/else ou max/2",
  7 => "Pour n > 1: n * factorial(n - 1)",
  8 => "head + sum(tail)",
  9 => "1 + length(tail)",
  10 => "Utilise Enum.reverse/1",
  11 => "Utilise Enum.map avec fn x -> x * 2 end",
  12 => "Utilise Enum.filter avec fn x -> rem(x, 2) == 0 end",
  31 => "fib(n-1) + fib(n-2)",
  33 => "Compare la string avec son inverse",
  62 => "for x <- list, rem(x, 2) == 0, do: x * x"
}

for i <- 1..100 do
  pattern = "kata_#{String.pad_leading(to_string(i), 3, "0")}_*.exs"
  files = Path.wildcard(pattern)

  if length(files) > 0 do
    file_path = hd(files)
    content = File.read!(file_path)

    # Skip si déjà mis à jour
    if String.contains?(content, "Code.require_file(\"celebration.exs\"") do
      IO.puts("⏭️  #{Path.basename(file_path)} déjà mis à jour")
    else
      # Trouve le nombre de tests
      test_count = length(Regex.scan(~r/test "/, content))

      # Extrait le module et les tests
      [header | _] = String.split(content, "# Tests")

      # Reconstruit le fichier
      new_content = """
      #{String.trim(header)}

      Code.require_file("celebration.exs", __DIR__)

      # Tests
      ExUnit.start(autorun: false)
      """ <>
        (content
         |> String.split("# Tests")
         |> Enum.at(1)
         |> String.split("ExUnit.start()")
         |> Enum.at(1)
         |> String.trim()) <>
        """

        # Lance les tests et affiche la célébration
        case ExUnit.run() do
          %{failures: 0} ->
            KataCelebration.celebrate(#{i}, #{test_count})

          _ ->
            KataCelebration.fail(#{if hints[i], do: "\"#{hints[i]}\"", else: "nil"})
        end
        """

      File.write!(file_path, new_content)
      IO.puts("✅ Mis à jour #{Path.basename(file_path)}")
    end
  end
end

IO.puts("\n🎉 Tous les katas ont été mis à jour avec le système de célébration!")
IO.puts("\n📖 Pour tester:")
IO.puts("   elixir kata_001_hello_world.exs")
