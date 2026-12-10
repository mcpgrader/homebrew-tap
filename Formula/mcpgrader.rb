class Mcpgrader < Formula
  desc "Report card for MCP servers: grades them A to F, offline"
  homepage "https://github.com/mcpgrader/mcpgrader"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.5/mcpgrader-aarch64-apple-darwin.tar.gz"
      sha256 "23db075c255969c8da2393409405ca10b3ae5b4df512327ab20f4364dfe7ecef"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.5/mcpgrader-x86_64-apple-darwin.tar.gz"
      sha256 "2a74be22a2d84a1501ba10728b5183eefa6593ff0389265e17358d1a56006e73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.5/mcpgrader-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e836d0a568c68657e8442b4a720004b0cbaf3efc4cff0f4909701339571de7c"
    end
    on_intel do
      url "https://github.com/mcpgrader/mcpgrader/releases/download/v0.4.5/mcpgrader-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "75dd7802244db8934fcc5f8294defc35b8b2a262080541467595063e393f0e64"
    end
  end

  def install
    bin.install "mcpgrader"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcpgrader --version")
  end
end
