class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.6/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "7c977852aa9dc63830dc78a278336bf9c3185592fd6d4242b5232b0a45c4ee23"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.6/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "bf7a93caefa71697326124a2727ffa8888503bc8bd2c947ae81ee940b80fd329"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.6/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1258f70bd184898912a68b653afe9e6d4bd7b41a1bdfe6e6675b9397288c5ca5"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.6/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38d4609c1c6de84afc4acf8e4c7a38f15dd04a3da5e157eef1493b48f2049b6f"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
