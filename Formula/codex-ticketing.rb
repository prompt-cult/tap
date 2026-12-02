# typed: false
# frozen_string_literal: true

class CodexTicketing < Formula
  desc "Tickets for your agents: immutable bodies, append-only comments, one shared SQLite DB"
  homepage "https://prompt-cult.github.io/codex-ticketing/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/prompt-cult/codex-ticketing/releases/download/v0.4.1/codex-ticketing-macos.tar.gz"
    sha256 "41414762f94670b010fb628c99947b10a654cd6a02f1de79ee6f2f352645ff0f"
  end
  on_linux do
    on_arm do
      url "https://github.com/prompt-cult/codex-ticketing/releases/download/v0.4.1/codex-ticketing-linux-arm64.tar.gz"
      sha256 "93d288ad4cd78c928f0b5aacd9a6708502d086ee412ff48b32f3d6364c0040da"
    end
    on_intel do
      url "https://github.com/prompt-cult/codex-ticketing/releases/download/v0.4.1/codex-ticketing-linux-amd64.tar.gz"
      sha256 "e5e61b6e3b605ea5269bf7208aba1a58ffafe3b0b42ec29c46ae1ddeb7361906"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_jar_script libexec/"run.sh", "codex-ticketing-serve"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/codex-ticketing-serve status || true")
  end
end
