class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.1/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "78525fbaf03050fe78b67182c2a7f93852755317665c9487748d8a65eabee642"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.1/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "d0348ca0c9be71a710cb1a8db2754d35607f9580da1b8418ef8e3c7646729a84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.1/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af132b42c83ab50c4b86d9004ae2e062821df590a80b9dc77799ab6203725c4e"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.1/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55ec188ddb8f25a1bbc082d6c171e8153ac75f8213a1403678e4d22010d80110"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
