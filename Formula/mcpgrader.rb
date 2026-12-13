class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.11/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "5e0be0c76850496b73757149f2076184d1cc1bf2f3f70883b88ea9cba46910e9"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.11/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "2e628ebb7f85db28accc72bf435dc04d139fd03ae97195050a599561d7d75498"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.11/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f0025931b8c32f763ced53d5ac85f3e430dd558b812af20d889dede776813a0"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.11/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "753c3183d49bbf1c7150a88df91d165362825850c0104f105ba2db665b8a207b"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
