class Permcheck < Formula
  desc "PreToolUse permission engine for Claude Code"
  homepage "https://github.com/saleem-mirza/marketplace"
  version "0.1.24"
  license "Apache-2.0"

  # Binaries are published as release assets on this public tap repo,
  # for a stable install URL independent of permcheck's own release layout.
  # See release.yml -> publish-homebrew.
  on_macos do
    on_arm do
      url "https://github.com/saleem-mirza/homebrew-tap/releases/download/v#{version}/permcheck-darwin-arm64"
      sha256 "41b8935b005750b0b7febb3c990cc8de69ac2015c16d13365df4bd1968a67a7b"
    end
    on_intel do
      url "https://github.com/saleem-mirza/homebrew-tap/releases/download/v#{version}/permcheck-darwin-x64"
      sha256 "a8adcc168fa9e0b8058833850080b2edb86e66b8f64858523c6cef412f07ae6e"
    end
  end

  def install
    bin.install Dir["permcheck-darwin-*"].first => "permcheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/permcheck --version")
  end
end
