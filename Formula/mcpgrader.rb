class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.13/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "2e4455911348bfdf59d66b783dc7aa6df3f54124ede1956a81bd36123f485fa8"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.13/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "b7ad664190e1573bd4efc8f4e10b6dc8bac7597abd1aae4411ef2971737d4db0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.13/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2e0ccaba05ebec29404e6816cc5134b6824ec8c1a0d8a02b7b8bcceaf06cecd"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.13/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "705c13a0326f13d12623a3d542cb6380dda6bc084d39cb679f5916ebbaf5f879"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
