class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.4/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "436dfdeb0a7a8af4728ca39d5fe755ce4a29f930f67fab096909fe95ffe71b19"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.4/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "8ebd6db9358ef75053dd0452876205e0877a5a12ee1a0fb7e7518fd92bf36edc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.4/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5e07b3f7a00ac8bc83a754bdaa2b9ba9b84fa1722e4f9d198ec8d4e00b9bd3b"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.4/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7bc62f81fd180610bac72960f56c29643636c1e1922beee658b762a3023b52d7"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
