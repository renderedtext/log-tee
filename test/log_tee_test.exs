defmodule LogTeeTest do
  use ExUnit.Case
  doctest LogTee

  import ExUnit.CaptureLog


  defmacro log_tee_test(severity, level \\ nil) do
    quote do
      f = fn -> LogTee.unquote(severity)(12, "6+6") end
      assert capture_log(f) =~ unquote(level || "[#{severity}] ")
      assert capture_log(f) =~ " 6+6: 12"
      assert f.() == 12
    end
  end

  test "debug" do log_tee_test(:debug) end
  test "info"  do log_tee_test(:info) end
  # Elixir prints this level as [warn] before 1.15 and as [warning] from then on
  test "warn"  do log_tee_test(:warn, ~r/\[warn(ing)?\] /) end
  test "error" do log_tee_test(:error) end
end

