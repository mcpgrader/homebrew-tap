class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.9/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "8a540a2897a3c6284efa4d017c87f7cf7f181e4fb00481408e7e448448585392"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.9/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "42f7f4b0c4ce07c4c31a0342984f830c957d91868eece370550f9991af4e6fe1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.9/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f270fad6d5fba2c961eae42306f23a6f228a0eb6fc4959010871429218d9f0e"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.9/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ebe6d76849672e15bdfdef61ce8391fcbb250db5103ac005257ece388f5a953"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
