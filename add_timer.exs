#!/usr/bin/env elixir

IO.puts("🔄 Ajout du timer et tracking à tous les katas...\n")

for i <- 1..100 do
  pattern = "kata_#{String.pad_leading(to_string(i), 3, "0")}_*.exs"
  files = Path.wildcard(pattern)

  if length(files) > 0 do
    file_path = hd(files)
    content = File.read!(file_path)

    # Skip si déjà mis à jour avec timer
    if String.contains?(content, "start_time = KataCelebration.start_timer()") do
      IO.puts("⏭️  #{Path.basename(file_path)} a déjà le timer")
    else
      # Trouve le nombre de tests
      test_count = length(Regex.scan(~r/test "/, content))

      # Extrait les parties
      [header_part, rest] = String.split(content, "Code.require_file", parts: 2)
      [require_part, code_part] = String.split(rest, "\n", parts: 2)

      # Trouve la partie celebration
      parts = String.split(code_part, "# Lance les tests et affiche la célébration")

      if length(parts) == 2 do
        [before_celebration, celebration_part] = parts

        # Extrait le numéro de kata depuis la célébration
        # Reconstruction avec timer
        new_content = """
        #{String.trim(header_part)}
        Code.require_file#{require_part}

        # Démarre le timer
        start_time = KataCelebration.start_timer()
        attempts = 1  # Incrémente à chaque fois que tu testes!

        #{String.trim(before_celebration)}

        # Lance les tests et affiche la célébration
        case ExUnit.run() do
          %{failures: 0} ->
            KataCelebration.celebrate(#{i}, #{test_count}, start_time, attempts)

          _ ->
        #{celebration_part |> String.split("_ ->") |> Enum.at(1) |> String.trim()}
        """

        File.write!(file_path, new_content)
        IO.puts("✅ Timer ajouté à #{Path.basename(file_path)}")
      else
        IO.puts("⚠️  Structure inattendue pour #{Path.basename(file_path)}")
      end
    end
  end
end

IO.puts("\n🎉 Timer et tracking ajoutés à tous les katas!")
IO.puts("\n📦 Installation de Jason pour le JSON...")
IO.puts("    mix archive.install hex jason")
