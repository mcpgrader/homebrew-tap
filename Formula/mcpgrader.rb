class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.2/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "0ba77ad5d70d3369d3129a10851b8af5a14364f4a171569ce2b43203ad6ce60d"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.2/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "109097dac9b85563d919a03addd1417c9065a12f501b9db6b634b1ba382d53f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.2/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c05caf977233f65e927a4280d82836cb0587e2338c45e2587fad4a5e54991274"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.2/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0786bd86a7b5eb8a2eeb5e7e45b959fe8f56a3f6a73854ab7bf8fbe54db68658"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
