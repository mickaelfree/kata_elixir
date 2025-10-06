
defmodule KataStats do
  @moduledoc """
  Gestionnaire de statistiques et progression pour les katas
  """

  @stats_file ".kata_stats.json"

  def load_stats do
    case File.read(@stats_file) do
      {:ok, content} ->
        JSON.decode!(content)

      {:error, _} ->
        %{
          "total_completed" => 0,
          "total_time" => 0,
          "total_attempts" => 0,
          "katas" => %{},
          "sessions" => [],
          "best_streak" => 0,
          "current_streak" => 0,
          "last_date" => nil
        }
    end
  end

  def save_stats(stats) do
    content = JSON.encode!(stats)
    File.write!(@stats_file, content)
  end

  def record_success(kata_number, time_seconds, attempts) do
    stats = load_stats()

    # Mise à jour des stats globales
    stats =
      stats
      |> Map.put("total_completed", stats["total_completed"] + 1)
      |> Map.put("total_time", stats["total_time"] + time_seconds)
      |> Map.put("total_attempts", stats["total_attempts"] + attempts)

    # Mise à jour du kata spécifique
    kata_key = "#{kata_number}"

    kata_stats =
      Map.get(stats["katas"], kata_key, %{
        "completed" => 0,
        "best_time" => nil,
        "total_time" => 0,
        "attempts" => []
      })

    kata_stats =
      kata_stats
      |> Map.put("completed", kata_stats["completed"] + 1)
      |> Map.put("total_time", kata_stats["total_time"] + time_seconds)
      |> Map.put(
        "best_time",
        if(kata_stats["best_time"],
          do: min(kata_stats["best_time"], time_seconds),
          else: time_seconds
        )
      )
      |> Map.put("attempts", [
        %{"time" => time_seconds, "date" => DateTime.utc_now() |> DateTime.to_iso8601()}
        | Enum.take(kata_stats["attempts"], 9)
      ])

    stats = put_in(stats, ["katas", kata_key], kata_stats)

    # Mise à jour du streak
    today = Date.utc_today() |> Date.to_iso8601()
    yesterday = Date.utc_today() |> Date.add(-1) |> Date.to_iso8601()

    stats =
      case stats["last_date"] do
        ^today ->
          stats

        ^yesterday ->
          current = stats["current_streak"] + 1

          stats
          |> Map.put("current_streak", current)
          |> Map.put("best_streak", max(stats["best_streak"], current))
          |> Map.put("last_date", today)

        _ ->
          stats
          |> Map.put("current_streak", 1)
          |> Map.put("last_date", today)
      end

    # Ajout de la session
    session = %{
      "kata" => kata_number,
      "time" => time_seconds,
      "attempts" => attempts,
      "date" => DateTime.utc_now() |> DateTime.to_iso8601()
    }

    stats = Map.put(stats, "sessions", [session | Enum.take(stats["sessions"], 99)])

    save_stats(stats)
    stats
  end

  def get_kata_stats(kata_number) do
    stats = load_stats()
    Map.get(stats["katas"], "#{kata_number}", nil)
  end

  def get_global_stats do
    load_stats()
  end
end

defmodule KataCelebration do
  @moduledoc """
  Module de célébration pour les katas Elixir avec timer et stats
  """

  @emojis [
    "🎉",
    "🎊",
    "🎈",
    "🎆",
    "✨",
    "💫",
    "⭐",
    "🌟",
    "🔥",
    "💪",
    "🚀",
    "🏆",
    "👏",
    "🎯",
    "💯",
    "⚡"
  ]

  @messages [
    "INCROYABLE!",
    "FANTASTIQUE!",
    "EXCELLENT!",
    "PARFAIT!",
    "MAGNIFIQUE!",
    "GÉNIAL!",
    "SUPERBE!",
    "EXTRAORDINAIRE!"
  ]

  @speed_messages %{
    fast: ["⚡ ULTRA RAPIDE!", "🚀 VITESSE DE LA LUMIÈRE!", "⏱️ RECORD BATTU!"],
    medium: ["👍 BON RYTHME!", "💪 BIEN JOUÉ!", "✨ EFFICACE!"],
    slow: ["🐢 PRENDS TON TEMPS!", "📚 L'IMPORTANT C'EST D'APPRENDRE!", "💭 RÉFLÉCHIS BIEN!"]
  }

  @colors %{
    reset: "\e[0m",
    red: "\e[31m",
    green: "\e[32m",
    yellow: "\e[33m",
    blue: "\e[34m",
    magenta: "\e[35m",
    cyan: "\e[36m",
    white: "\e[37m",
    bright_green: "\e[92m",
    bright_yellow: "\e[93m",
    bright_blue: "\e[94m",
    bright_magenta: "\e[95m",
    bright_cyan: "\e[96m"
  }

  def start_timer do
    System.monotonic_time(:second)
  end

  def celebrate(kata_number, total_tests \\ 1, start_time \\ nil, attempts \\ 1) do
    # Calcul du temps
    time_seconds =
      if start_time do
        System.monotonic_time(:second) - start_time
      else
        0
      end

    # Enregistrement des stats
    stats = KataStats.record_success(kata_number, time_seconds, attempts)

    clear_line()
    IO.puts("\n")

    # Animation de célébration
    animate_success()

    # Message principal
    color = random_color()
    message = Enum.random(@messages)

    IO.puts(
      color <> center("#{random_emoji()} #{random_emoji()} #{random_emoji()}") <> @colors.reset
    )

    IO.puts(color <> center("KATA #{kata_number} RÉUSSI!") <> @colors.reset)
    IO.puts(color <> center(message) <> @colors.reset)

    # Message de vitesse
    speed_msg = get_speed_message(time_seconds, kata_number)
    IO.puts(color <> center(speed_msg) <> @colors.reset)

    IO.puts(
      color <> center("#{random_emoji()} #{random_emoji()} #{random_emoji()}") <> @colors.reset
    )

    IO.puts("\n")

    # Stats de la session
    IO.puts(@colors.bright_cyan <> "⏱️  TEMPS & PERFORMANCE:" <> @colors.reset)
    display_time_stats(time_seconds, attempts, kata_number, stats)

    IO.puts("\n")

    # Stats générales
    IO.puts(@colors.bright_cyan <> "📊 STATISTIQUES:" <> @colors.reset)
    IO.puts("   ✅ Tests réussis: #{@colors.bright_green}#{total_tests}/#{total_tests}#{@colors.reset}")
    IO.puts("   🎯 Précision: #{@colors.bright_green}100%#{@colors.reset}")
    IO.puts("   💪 Niveau Elixir: #{@colors.bright_yellow}+1#{@colors.reset}")

    # Stats globales
    IO.puts("\n#{@colors.bright_magenta}🏆 STATS GLOBALES:#{@colors.reset}")
    display_global_stats(stats)

    # Barre de progression
    progress = kata_number / 100 * 100
    IO.puts("\n#{@colors.bright_magenta}📈 PROGRESSION GLOBALE:#{@colors.reset}")
    display_progress_bar(kata_number, 100)
    IO.puts("   #{kata_number}/100 katas (#{trunc(progress)}%)")

    # Badges et achievements
    display_achievements(stats, kata_number)

    # Prochain kata
    if kata_number < 100 do
      IO.puts("\n#{@colors.bright_yellow}🔥 PROCHAIN DÉFI:#{@colors.reset}")
      next_kata = String.pad_leading("#{kata_number + 1}", 3, "0")
      IO.puts("   #{@colors.bright_green}1.#{@colors.reset} git reset --hard HEAD")
      IO.puts("   #{@colors.bright_green}2.#{@colors.reset} elixir kata_#{next_kata}_*.exs")
    else
      display_final_celebration(stats)
    end

    IO.puts("\n")
  end

  def fail(hint \\ nil) do
    IO.puts("\n")
    IO.puts(@colors.red <> "❌ Pas encore... Tu y es presque! 💪" <> @colors.reset)

    if hint do
      IO.puts(@colors.yellow <> "💡 Astuce: #{hint}" <> @colors.reset)
    end

    IO.puts("\n")
  end

  defp display_time_stats(time_seconds, attempts, kata_number, stats) do
    minutes = div(time_seconds, 60)
    seconds = rem(time_seconds, 60)

    time_str =
      if minutes > 0 do
        "#{minutes}m #{seconds}s"
      else
        "#{seconds}s"
      end

    IO.puts("   ⏱️  Temps: #{@colors.bright_green}#{time_str}#{@colors.reset}")
    IO.puts("   🔄 Tentatives: #{@colors.bright_yellow}#{attempts}#{@colors.reset}")

    # Meilleur temps personnel
    kata_stats = Map.get(stats["katas"], "#{kata_number}", %{})

    if kata_stats["best_time"] && kata_stats["best_time"] < time_seconds do
      best_min = div(kata_stats["best_time"], 60)
      best_sec = rem(kata_stats["best_time"], 60)

      best_str =
        if best_min > 0 do
          "#{best_min}m #{best_sec}s"
        else
          "#{best_sec}s"
        end

      IO.puts("   🏅 Ton record: #{@colors.bright_cyan}#{best_str}#{@colors.reset}")
    else
      IO.puts("   🎊 #{@colors.bright_cyan}NOUVEAU RECORD PERSONNEL!#{@colors.reset}")
    end

    # Vitesse moyenne
    if stats["total_completed"] > 0 do
      avg_time = div(stats["total_time"], stats["total_completed"])
      avg_min = div(avg_time, 60)
      avg_sec = rem(avg_time, 60)

      avg_str =
        if avg_min > 0 do
          "#{avg_min}m #{avg_sec}s"
        else
          "#{avg_sec}s"
        end

      IO.puts("   📊 Moyenne: #{@colors.white}#{avg_str}/kata#{@colors.reset}")
    end
  end

  defp display_global_stats(stats) do
    IO.puts("   🎯 Katas complétés: #{@colors.bright_green}#{stats["total_completed"]}#{@colors.reset}")
    IO.puts("   🔥 Série actuelle: #{@colors.bright_yellow}#{stats["current_streak"]} jour(s)#{@colors.reset}")
    IO.puts("   🏆 Meilleure série: #{@colors.bright_cyan}#{stats["best_streak"]} jour(s)#{@colors.reset}")

    total_hours = div(stats["total_time"], 3600)
    total_mins = div(rem(stats["total_time"], 3600), 60)

    if total_hours > 0 do
      IO.puts("   ⏰ Temps total: #{@colors.bright_magenta}#{total_hours}h #{total_mins}m#{@colors.reset}")
    else
      IO.puts("   ⏰ Temps total: #{@colors.bright_magenta}#{total_mins}m#{@colors.reset}")
    end
  end

  defp display_achievements(stats, kata_number) do
    achievements = []

    # Premier kata
    if kata_number == 1 do
      achievements = ["🎖️ PREMIER PAS" | achievements]
    end

    # Milestones
    milestones = [10, 25, 50, 75, 100]

    if kata_number in milestones do
      achievements = ["🏅 MILESTONE #{kata_number}" | achievements]
    end

    # Streak
    if stats["current_streak"] >= 7 do
      achievements = ["🔥 UNE SEMAINE DE FEU!" | achievements]
    end

    if stats["current_streak"] >= 30 do
      achievements = ["⚡ UN MOIS INCROYABLE!" | achievements]
    end

    # Vitesse
    if stats["total_completed"] >= 10 do
      avg_time = div(stats["total_time"], stats["total_completed"])

      if avg_time < 60 do
        achievements = ["⚡ SPEED MASTER" | achievements]
      end
    end

    # Affichage
    if length(achievements) > 0 do
      IO.puts("\n#{@colors.bright_yellow}🎖️  ACHIEVEMENTS DÉBLOQUÉS:#{@colors.reset}")

      Enum.each(achievements, fn achievement ->
        IO.puts("   #{@colors.bright_green}#{achievement}#{@colors.reset}")
      end)
    end
  end

  defp display_final_celebration(stats) do
    IO.puts("\n")
    IO.puts(@colors.bright_yellow <> center("🏆 🏆 🏆 🏆 🏆") <> @colors.reset)
    IO.puts(@colors.bright_magenta <> center("TU AS COMPLÉTÉ LES 100 KATAS!") <> @colors.reset)
    IO.puts(@colors.bright_cyan <> center("TU ES UN MAÎTRE ELIXIR!") <> @colors.reset)
    IO.puts(@colors.bright_yellow <> center("🏆 🏆 🏆 🏆 🏆") <> @colors.reset)

    total_hours = div(stats["total_time"], 3600)
    total_mins = div(rem(stats["total_time"], 3600), 60)

    IO.puts("\n")
    IO.puts(@colors.bright_green <> center("STATISTIQUES FINALES:") <> @colors.reset)
    IO.puts(center("Temps total: #{total_hours}h #{total_mins}m"))
    IO.puts(center("Meilleure série: #{stats["best_streak"]} jours"))
    IO.puts(center("Tentatives totales: #{stats["total_attempts"]}"))
  end

  defp get_speed_message(time_seconds, kata_number) do
    # Temps attendu basé sur la difficulté
    expected_time =
      cond do
        kata_number <= 30 -> 120
        kata_number <= 60 -> 180
        kata_number <= 80 -> 300
        true -> 420
      end

    cond do
      time_seconds < expected_time * 0.5 ->
        Enum.random(@speed_messages.fast)

      time_seconds < expected_time * 1.2 ->
        Enum.random(@speed_messages.medium)

      true ->
        Enum.random(@speed_messages.slow)
    end
  end

  defp animate_success do
    frames = [
      "⠋",
      "⠙",
      "⠹",
      "⠸",
      "⠼",
      "⠴",
      "⠦",
      "⠧",
      "⠇",
      "⠏"
    ]

    for _ <- 1..10 do
      frame = Enum.random(frames)
      IO.write("\r#{@colors.bright_green}#{frame} Vérification...#{@colors.reset}")
      Process.sleep(50)
    end

    IO.write("\r#{@colors.bright_green}✓ Tous les tests passent!#{@colors.reset}          \n")
  end

  defp display_progress_bar(current, total) do
    width = 40
    filled = trunc(current / total * width)
    empty = width - filled

    bar =
      @colors.bright_green <>
        String.duplicate("█", filled) <>
        @colors.white <>
        String.duplicate("░", empty) <>
        @colors.reset

    IO.puts("   [#{bar}]")
  end

  defp center(text) do
    width = 60
    text_length = String.length(String.replace(text, ~r/\e\[\d+m/, ""))
    padding = max(0, div(width - text_length, 2))
    String.duplicate(" ", padding) <> text
  end

  defp random_emoji, do: Enum.random(@emojis)

  defp random_color do
    colors = [:bright_green, :bright_yellow, :bright_blue, :bright_magenta, :bright_cyan]
    @colors[Enum.random(colors)]
  end

  defp clear_line, do: IO.write("\r\e[K")
end
