class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.3/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "f915fd7bae2181b8b1a74b2f13a45a13898842d4b60a3c458c9bf153a60be865"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.3/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "620358b0af85217cf948d62a14a8d80133b383507bb92f019ae459705367f73a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.3/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b487373757b276664777d45117b79b74be5546e644e03b3b2186638e139c976"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.3/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "790c90d1da0b61949ca83c0a14a16b5f4d1f67ea4c3bddc80d634572a30bd52a"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
