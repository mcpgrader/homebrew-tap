class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.2/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "1e9cb3ef07f2f767637c7e07ca3be45035f94679f385f67136bb300a40f1a572"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.2/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "23c8cf334837dc29438eed47e4f0479fa9407e4f8ba1dc5fc310e82b9e4350d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.2/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "389c9d4fa8579d43669ba959e7135d3ab93bcd7838087eb5d4210d9ecf8a5de1"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.2/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "800467f88d11e606678cdcf2557f17d699e962636c57425d4dafe58e7260e20e"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
