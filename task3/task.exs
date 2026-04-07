defmodule Main do
  def run do
    IO.puts("Введите количество чисел:")
    n = IO.gets("") |> String.trim() |> String.to_integer()

    IO.puts("Введите #{n} чисел через пробел:")
    nums = IO.gets("") |> String.trim() |> String.split()

    result = Enum.map(nums, fn num ->
      if String.length(num) == 1 do
        "-"
      else
        num
        |> String.graphemes()
        |> Enum.count(fn c ->
          {d, _} = Integer.parse(c)
          rem(d, 2) == 0
        end)
        |> Integer.to_string()
      end
    end)
    |> Enum.join(" ")

    IO.puts(result)
  end
end

Main.run()
