#!/usr/bin/env elixir

# Script pour ajouter la célébration à tous les katas

celebration_template = fn kata_num, next_kata_num ->
  """

  # Lance automatiquement les tests
  ExUnit.run()

  # Affiche la célébration si tous les tests passent
  case ExUnit.run() do
    %{failures: 0} ->
      IO.puts("\\n")
      IO.puts("🎉🎉🎉 BRAVO! TU AS RÉUSSI LE KATA #{String.pad_leading(to_string(kata_num), 3, "0")}! 🎉🎉🎉")
      IO.puts("💪 +1 NIVEAU EN ELIXIR! 💪")
      IO.puts("⭐⭐⭐⭐⭐ EXCELLENT TRAVAIL! ⭐⭐⭐⭐⭐")
      #{if kata_num < 100 do
        """
        IO.puts("\\n🔥 PRÊT POUR LE PROCHAIN DÉFI? 🔥")
        IO.puts("   👉 git reset --hard HEAD")
        IO.puts("   👉 elixir kata_#{String.pad_leading(to_string(next_kata_num), 3, "0")}_*.exs")
        """
      else
        """
        IO.puts("\\n🏆🏆🏆 TU AS COMPLÉTÉ TOUS LES 100 KATAS! 🏆🏆🏆")
        IO.puts("🎓 TU ES MAINTENANT UN MAÎTRE ELIXIR! 🎓")
        IO.puts("🚀 Continue à pratiquer et à construire des projets géniaux! 🚀")
        """
      end}
      IO.puts("\\n")

    _ ->
      IO.puts("\\n❌ Pas encore... Continue! Tu peux le faire! 💪\\n")
  end
  """
end

for i <- 1..100 do
  kata_file = "kata_#{String.pad_leading(to_string(i), 3, "0")}_*.exs"
  files = Path.wildcard(kata_file)

  if length(files) > 0 do
    file = hd(files)
    content = File.read!(file)

    # Vérifie si la célébration existe déjà
    unless String.contains?(content, "# Lance automatiquement les tests") do
      # Trouve la fin du dernier end
      lines = String.split(content, "\n")
      last_end_index = Enum.find_index(Enum.reverse(lines), &String.match?(&1, ~r/^end\s*$/))

      if last_end_index do
        insert_index = length(lines) - last_end_index
        new_lines =
          Enum.slice(lines, 0, insert_index) ++
            [celebration_template.(i, i + 1)] ++
            Enum.slice(lines, insert_index, length(lines))

        new_content = Enum.join(new_lines, "\n")
        File.write!(file, new_content)
        IO.puts("✅ Ajouté célébration à #{file}")
      end
    else
      IO.puts("⏭️  #{file} a déjà une célébration")
    end
  end
end

IO.puts("\n🎉 Terminé! Toutes les célébrations ont été ajoutées!")
