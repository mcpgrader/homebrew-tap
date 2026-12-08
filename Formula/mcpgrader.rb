class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.0/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "a32319cfe8901453659a28bd110aa08520ad7e2d92ed3cb124c9bc7f19ff6be4"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.0/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "bba61803210843fbd20be5c2cbb305e9b5ba0ea9183228c05fb32a61a8c6aca2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.0/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3df136fe215a9fd6c85f4ec562ee3c630a31441e2ce25c35e50c977e3a429e18"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.0/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96790ea5b49d9cd40e973390ba61aed5158f2e045da687440f7606e57242811e"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
