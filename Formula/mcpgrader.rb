class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.12/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "6c2d6b0a46fe0940271db4d5afe44317a0750497e9d8da4ec6b15fbf079bc689"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.12/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "f4aaf82c6757c63aaed8fd673c04694bdf20f68826a3b51ab4739962714b1ebf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.12/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee2d92e611866f36981366fe98deae2fd7dea9aba587e0b3c0a4a003a3bd14f5"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.12/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e7a11119d3b106743029122b8d2c0d10e70d61c33cb0d7f8245170a771185e9"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
