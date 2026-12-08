class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.3/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "ea1cbe80babf374c6b372a898a02f8dabcbe003dee6531bb9303f794a7c7fdcc"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.3/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "bb3804bad8a912acce56705d8bd1557dec8a7365fee9157e0d8eef05efb968e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.3/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41f656ab1724f3d1b99f8c78131c0adae90a4bf9b12b20fa1bd72cc6c52c2531"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.3/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ce9ce7b72f79f5fb3a883a9325dccd72259d171dbb534656f12e02e7a10d626"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
