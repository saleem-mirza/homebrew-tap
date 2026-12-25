class Permcheck < Formula
  desc "PreToolUse permission engine for Claude Code"
  homepage "https://github.com/saleem-mirza/marketplace"
  version "0.1.30"
  license "Apache-2.0"

  # Binaries are published as release assets on this public tap repo,
  # for a stable install URL independent of permcheck's own release layout.
  # See release.yml -> publish-homebrew.
  on_macos do
    on_arm do
      url "https://github.com/saleem-mirza/homebrew-tap/releases/download/v#{version}/permcheck-darwin-arm64"
      sha256 "3cc4a2e85556c1e76032614ce176a13705d96fa4ec8c46acf104286f18fd4c9b"
    end
    on_intel do
      url "https://github.com/saleem-mirza/homebrew-tap/releases/download/v#{version}/permcheck-darwin-x64"
      sha256 "831fb7c7c8b3a634ad37bd3306620d7717c4e6999cc1ca38c68b904fd44e8184"
    end
  end

  def install
    bin.install Dir["permcheck-darwin-*"].first => "permcheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/permcheck --version")
  end
end
