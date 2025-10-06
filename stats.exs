#!/usr/bin/env elixir

# Visualiseur de statistiques pour les katas

Code.require_file("celebration.exs", __DIR__)

defmodule StatsViewer do
  @colors %{
    reset: "\e[0m",
    green: "\e[32m",
    yellow: "\e[33m",
    blue: "\e[34m",
    magenta: "\e[35m",
    cyan: "\e[36m",
    bright_green: "\e[92m",
    bright_yellow: "\e[93m",
    bright_cyan: "\e[96m"
  }

  def display do
    stats = KataStats.load_stats()

    IO.puts("\n")
    IO.puts(@colors.bright_cyan <> "╔══════════════════════════════════════════════╗" <> @colors.reset)
    IO.puts(@colors.bright_cyan <> "║       🏆 TES STATISTIQUES ELIXIR 🏆         ║" <> @colors.reset)
    IO.puts(@colors.bright_cyan <> "╚══════════════════════════════════════════════╝" <> @colors.reset)
    IO.puts("\n")

    # Stats globales
    IO.puts(@colors.bright_green <> "📊 RÉSUMÉ GLOBAL:" <> @colors.reset)
    IO.puts("   Katas complétés: #{@colors.yellow}#{stats["total_completed"]}/100#{@colors.reset}")

    progress = stats["total_completed"] / 100 * 100
    IO.puts("   Progression: #{@colors.green}#{trunc(progress)}%#{@colors.reset}")

    total_hours = div(stats["total_time"], 3600)
    total_mins = div(rem(stats["total_time"], 3600), 60)
    IO.puts("   Temps total: #{@colors.cyan}#{total_hours}h #{total_mins}m#{@colors.reset}")

    if stats["total_completed"] > 0 do
      avg = div(stats["total_time"], stats["total_completed"])
      avg_min = div(avg, 60)
      avg_sec = rem(avg, 60)
      IO.puts("   Temps moyen: #{@colors.magenta}#{avg_min}m #{avg_sec}s#{@colors.reset}")
    end

    IO.puts("\n")

    # Streaks
    IO.puts(@colors.bright_yellow <> "🔥 SÉRIES:" <> @colors.reset)
    IO.puts("   Série actuelle: #{@colors.yellow}#{stats["current_streak"]} jour(s)#{@colors.reset}")
    IO.puts("   Meilleure série: #{@colors.green}#{stats["best_streak"]} jour(s)#{@colors.reset}")

    IO.puts("\n")

    # Dernières sessions
    if length(stats["sessions"]) > 0 do
      IO.puts(@colors.bright_cyan <> "📅 DERNIÈRES SESSIONS:" <> @colors.reset)

      stats["sessions"]
      |> Enum.take(10)
      |> Enum.each(fn session ->
        date = session["date"] |> String.split("T") |> hd()
        time = session["date"] |> String.split("T") |> Enum.at(1) |> String.slice(0..7)
        kata_num = String.pad_leading("#{session["kata"]}", 3, "0")

        time_min = div(session["time"], 60)
        time_sec = rem(session["time"], 60)

        time_str =
          if time_min > 0 do
            "#{time_min}m#{time_sec}s"
          else
            "#{time_sec}s"
          end

        IO.puts("   📝 Kata #{kata_num} - #{time_str} - #{date} #{time}")
      end)

      IO.puts("\n")
    end

    # Top 10 meilleurs temps
    if map_size(stats["katas"]) > 0 do
      IO.puts(@colors.bright_green <> "⚡ TOP 10 MEILLEURS TEMPS:" <> @colors.reset)

      stats["katas"]
      |> Enum.filter(fn {_k, v} -> v["best_time"] != nil end)
      |> Enum.sort_by(fn {_k, v} -> v["best_time"] end)
      |> Enum.take(10)
      |> Enum.with_index(1)
      |> Enum.each(fn {{k, v}, idx} ->
        kata_num = String.pad_leading(k, 3, "0")
        time_min = div(v["best_time"], 60)
        time_sec = rem(v["best_time"], 60)

        time_str =
          if time_min > 0 do
            "#{time_min}m#{time_sec}s"
          else
            "#{time_sec}s"
          end

        medal =
          case idx do
            1 -> "🥇"
            2 -> "🥈"
            3 -> "🥉"
            _ -> "  "
          end

        IO.puts("   #{medal} #{idx}. Kata #{kata_num}: #{@colors.green}#{time_str}#{@colors.reset}")
      end)

      IO.puts("\n")
    end

    # Achievements
    achievements = get_achievements(stats)

    if length(achievements) > 0 do
      IO.puts(@colors.bright_yellow <> "🎖️  ACHIEVEMENTS DÉBLOQUÉS:" <> @colors.reset)

      Enum.each(achievements, fn {emoji, name} ->
        IO.puts("   #{emoji} #{name}")
      end)

      IO.puts("\n")
    end
  end

  defp get_achievements(stats) do
    achievements = []

    # Milestones
    if stats["total_completed"] >= 1, do: achievements = [{"🎯", "Premier Kata"} | achievements]
    if stats["total_completed"] >= 10, do: achievements = [{"🏅", "10 Katas"} | achievements]
    if stats["total_completed"] >= 25, do: achievements = [{"🏆", "25 Katas"} | achievements]
    if stats["total_completed"] >= 50, do: achievements = [{"💎", "50 Katas"} | achievements]
    if stats["total_completed"] >= 75, do: achievements = [{"👑", "75 Katas"} | achievements]

    if stats["total_completed"] >= 100,
      do: achievements = [{"🎓", "Maître Elixir"} | achievements]

    # Streaks
    if stats["best_streak"] >= 7,
      do: achievements = [{"🔥", "Une Semaine de Feu"} | achievements]

    if stats["best_streak"] >= 30,
      do: achievements = [{"⚡", "Un Mois Incroyable"} | achievements]

    # Vitesse
    if stats["total_completed"] >= 10 do
      avg_time = div(stats["total_time"], stats["total_completed"])

      if avg_time < 60,
        do: achievements = [{"⚡", "Speed Master"} | achievements]
    end

    Enum.reverse(achievements)
  end
end

StatsViewer.display()
