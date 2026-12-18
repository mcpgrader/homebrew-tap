class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.14/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "5c5d7725ba1a58be4649be87652b7c6986a7077e909a37aabf55a1099e373bb0"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.14/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "c17fcb822924007897b4aa06796be9568dc384c5032be2dfc7a41e85f3f464cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.14/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3f313b601705dbc546b55ba3ecb1c99089156b7a27284395626ba089b92d862"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.14/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a06fef689d1297f011f947e562ec556425d34b67757b29c30ed4959b50e5f427"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
