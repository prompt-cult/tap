# typed: false
# frozen_string_literal: true

class GitVeil < Formula
  desc "Secret management for git repositories using age X25519 encryption"
  homepage "https://prompt-cult.github.io/git-veil/"
  # The top-level url and sha256 are the Linux channel: one
  # x86_64 binary, no aarch64 asset exists. on_macos overrides
  # them for macOS. on_linux blocks may not carry url or sha256
  # (brew audit), so the top level is the only audit-clean home,
  # and url precedes license per rubocop component order.
  url "https://github.com/prompt-cult/git-veil/releases/download/v0.20.2/git-veil-linux-x86_64"
  sha256 "75a4c0e557d658613130da81af32338a40a47fa84f0e75df60830667d9c4050c"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/prompt-cult/git-veil/releases/download/v0.20.2/git-veil-macos-aarch64"
      sha256 "85268436d714e34f8e751a28672472e18c306f4c304caa8b2a9ec4aa363c0415"
    end
    on_intel do
      url "https://github.com/prompt-cult/git-veil/releases/download/v0.20.2/git-veil-macos-x86_64"
      sha256 "fec601c02fa7433e4adc85aae27b2bcfecef69b3f2fc105f3f754bd4e1a05fc7"
    end
  end

  def install
    bin.install Dir["git-veil-*"].first => "git-veil"
  end

  test do
    assert_match "git-veil #{version}", shell_output("#{bin}/git-veil --version")
  end
end
