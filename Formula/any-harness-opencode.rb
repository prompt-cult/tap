# typed: false
# frozen_string_literal: true

class AnyHarnessOpencode < Formula
  desc "Translating proxy: OAI Responses API - OpenCode Zen/Go (GPT passthrough + Anthropic + Chat translation)"
  homepage "https://prompt-cult.github.io/any-harness-opencode/"
  license "Apache-2.0"

  # Checksums are placeholders until the first published release of
  # any-harness-opencode; the brew-tap workflow replaces them with the
  # release assets' SHA-256 on the first published release.
  on_macos do
    on_arm do
      url "https://github.com/prompt-cult/any-harness-opencode/releases/download/v0.1.0/any-harness-opencode-macos-aarch64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/prompt-cult/any-harness-opencode/releases/download/v0.1.0/any-harness-opencode-macos-x86_64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prompt-cult/any-harness-opencode/releases/download/v0.1.0/any-harness-opencode-linux-aarch64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/prompt-cult/any-harness-opencode/releases/download/v0.1.0/any-harness-opencode-linux-x86_64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install Dir["any-harness-opencode-*"].first => "any-harness-opencode"
  end

  test do
    assert_match "any-harness-opencode", shell_output("#{bin}/any-harness-opencode --help")
  end
end
