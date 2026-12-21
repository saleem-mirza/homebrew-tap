class Permcheck < Formula
  desc "PreToolUse permission engine for Claude Code"
  homepage "https://github.com/saleem-mirza/marketplace"
  version "0.1.25"
  license "Apache-2.0"

  # Binaries are published as release assets on this public tap repo,
  # for a stable install URL independent of permcheck's own release layout.
  # See release.yml -> publish-homebrew.
  on_macos do
    on_arm do
      url "https://github.com/saleem-mirza/homebrew-tap/releases/download/v#{version}/permcheck-darwin-arm64"
      sha256 "117f8333aa01726b8fdb286badaee0832d5ed378c27e9a15ad8b04b3a697a97c"
    end
    on_intel do
      url "https://github.com/saleem-mirza/homebrew-tap/releases/download/v#{version}/permcheck-darwin-x64"
      sha256 "6d00603d8d07cc1f12f0f4f7878b627b74f2778fbd72f4cd5b85aa0943073a41"
    end
  end

  def install
    bin.install Dir["permcheck-darwin-*"].first => "permcheck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/permcheck --version")
  end
end
