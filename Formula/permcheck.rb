class Permcheck < Formula
  desc "PreToolUse permission engine for Claude Code"
  homepage "https://github.com/saleem-mirza/marketplace"
  version "0.1.26"
  license "Apache-2.0"

  # Binaries are published as release assets on this public tap repo,
  # for a stable install URL independent of permcheck's own release layout.
  # See release.yml -> publish-homebrew.
  on_macos do
    on_arm do
      url "https://github.com/saleem-mirza/homebrew-tap/releases/download/v#{version}/permcheck-darwin-arm64"
      sha256 "9956dc3e46b3469af61e92b6b29f1612bc021898092f5af3952949d6417882b4"
    end
    on_intel do
      url "https://github.com/saleem-mirza/homebrew-tap/releases/download/v#{version}/permcheck-darwin-x64"
      sha256 "693b6a03e66add3ec62a225eaba5cbb58efeec09aab987d58e8e9fe082eeb55a"
    end
  end

  def install
    bin.install Dir["permcheck-darwin-*"].first => "permcheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/permcheck --version")
  end
end
