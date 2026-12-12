class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.10/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "3595c75d15cd1f8b235c116d99b67262e4c9ea05eae975f01010670991997e10"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.10/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "dc296d53092cf4a17f833573ab9681babf94434e2587dd465b81f9ec61e63020"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.10/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d760e794a0e6b5fb86a3fecd97cc5a3ba72049cccd01287acc778428cbfdd493"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.10/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70be87aab580094d16ed169d2e79881b92967f3183ae12c51db46e177086215d"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
