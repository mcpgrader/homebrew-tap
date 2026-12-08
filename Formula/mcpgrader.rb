class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.0/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "2936a2111695099a5e9b93552f70be17e56b859d08f8aceca69c7d97eabb07bb"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.0/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "60da7a41ccd71634337b58d06ebc6b51357dc538a56f2cc51d9997f85a25dfc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.0/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c83694aa1e666e71546ee40bb810cce6736c52417d5a2299c168d7787181a705"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.3.0/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5251e37647dfd3bb204f41031eeef039b6d5e20f692e34a4d6d094ac2d13124"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
