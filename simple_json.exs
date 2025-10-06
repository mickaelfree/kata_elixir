defmodule SimpleJSON do
  @moduledoc """
  Simple JSON encoder/decoder sans dépendances externes
  """

  def encode!(data) do
    encode_value(data)
  end

  def decode!(json) do
    {value, _rest} = parse_value(String.trim(json))
    value
  end

  # Encoding
  defp encode_value(nil), do: "null"
  defp encode_value(true), do: "true"
  defp encode_value(false), do: "false"
  defp encode_value(num) when is_number(num), do: "#{num}"
  defp encode_value(str) when is_binary(str), do: "\"#{escape_string(str)}\""

  defp encode_value(list) when is_list(list) do
    "[" <> (Enum.map(list, &encode_value/1) |> Enum.join(",")) <> "]"
  end

  defp encode_value(map) when is_map(map) do
    pairs =
      map
      |> Enum.map(fn {k, v} -> "\"#{k}\":" <> encode_value(v) end)
      |> Enum.join(",")

    "{" <> pairs <> "}"
  end

  defp escape_string(str) do
    str
    |> String.replace("\\", "\\\\")
    |> String.replace("\"", "\\\"")
    |> String.replace("\n", "\\n")
    |> String.replace("\r", "\\r")
    |> String.replace("\t", "\\t")
  end

  # Decoding
  defp parse_value(json) do
    json = String.trim_leading(json)

    cond do
      String.starts_with?(json, "null") -> {nil, String.slice(json, 4..-1//1)}
      String.starts_with?(json, "true") -> {true, String.slice(json, 4..-1//1)}
      String.starts_with?(json, "false") -> {false, String.slice(json, 5..-1//1)}
      String.starts_with?(json, "\"") -> parse_string(json)
      String.starts_with?(json, "[") -> parse_array(json)
      String.starts_with?(json, "{") -> parse_object(json)
      true -> parse_number(json)
    end
  end

  defp parse_string(json) do
    # Skip opening quote
    json = String.slice(json, 1..-1//1)

    {str, rest} =
      json
      |> String.split("\"", parts: 2)
      |> case do
        [str, rest] -> {str, rest}
        [str] -> {str, ""}
      end

    {unescape_string(str), rest}
  end

  defp unescape_string(str) do
    str
    |> String.replace("\\n", "\n")
    |> String.replace("\\r", "\r")
    |> String.replace("\\t", "\t")
    |> String.replace("\\\"", "\"")
    |> String.replace("\\\\", "\\")
  end

  defp parse_array(json) do
    # Skip opening bracket
    json = String.slice(json, 1..-1//1) |> String.trim_leading()

    parse_array_elements(json, [])
  end

  defp parse_array_elements("]" <> rest, acc) do
    {Enum.reverse(acc), rest}
  end

  defp parse_array_elements(json, acc) do
    {value, rest} = parse_value(json)
    rest = String.trim_leading(rest)

    case rest do
      "," <> rest ->
        parse_array_elements(String.trim_leading(rest), [value | acc])

      _ ->
        parse_array_elements(rest, [value | acc])
    end
  end

  defp parse_object(json) do
    # Skip opening brace
    json = String.slice(json, 1..-1//1) |> String.trim_leading()

    parse_object_pairs(json, %{})
  end

  defp parse_object_pairs("}" <> rest, acc) do
    {acc, rest}
  end

  defp parse_object_pairs(json, acc) do
    # Parse key
    {key, rest} = parse_string(json)
    rest = String.trim_leading(rest)

    # Skip colon
    rest = case rest do
      ":" <> r -> r
      _ -> raise "Expected ':' in object"
    end
    rest = String.trim_leading(rest)

    # Parse value
    {value, rest} = parse_value(rest)
    rest = String.trim_leading(rest)

    acc = Map.put(acc, key, value)

    case rest do
      "," <> rest ->
        parse_object_pairs(String.trim_leading(rest), acc)

      _ ->
        parse_object_pairs(rest, acc)
    end
  end

  defp parse_number(json) do
    # Extract number string
    {num_str, rest} =
      json
      |> String.split(~r/[,\}\]\s]/, parts: 2)
      |> case do
        [num_str, rest] -> {num_str, rest}
        [num_str] -> {num_str, ""}
      end

    num =
      if String.contains?(num_str, ".") do
        String.to_float(num_str)
      else
        String.to_integer(num_str)
      end

    {num, rest}
  end
end
