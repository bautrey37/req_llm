defmodule ReqLLM.Coverage.Anthropic.ServerSideFallbackTest do
  use ExUnit.Case, async: false

  import ReqLLM.Test.Helpers

  @moduletag :coverage
  @moduletag provider: "anthropic"
  @moduletag timeout: 180_000

  @model_spec "anthropic:claude-opus-5-5"

  @tag ReqLLM.Test.CompatibilityScenario.tag!(:server_side_fallback_default)
  @tag model: "claude-opus-5-5"
  test "server-side fallbacks in default mode are accepted" do
    opts =
      fixture_opts(ReqLLM.Test.CompatibilityScenario.fixture!(:server_side_fallback_default),
        provider_options: [anthropic_fallbacks: "default"]
      )

    {:ok, response} =
      ReqLLM.generate_text(@model_spec, "Name one herb used in Italian cooking.", opts)

    text = ReqLLM.Response.text(response)
    assert is_binary(text) and text != ""
  end
end
