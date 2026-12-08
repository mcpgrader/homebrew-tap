class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.1/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "27de3e5ed7680ff52aa8410c298c2edc9aa7e2fea43bafaba2261b1811ddeca9"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.1/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "8e6555e246f0b0fc250901b5f0ddc62b066ed37e899d939c5cd22228ce073ed2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.1/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76759e44e4972e0f499c9d88aa1059ff53214a153d628a4db1934da931b127ba"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.1/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76821567db18951d28fb1c80ea5cc8d5450881eef8bbfed93616a8cf74c0d1d5"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
