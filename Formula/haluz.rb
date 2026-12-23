class Haluz < Formula
  desc "Stateless, sandboxed ripgrep + Tree-sitter type-aware MCP server"
  homepage "https://github.com/PixCZ/haluz"
  url "https://github.com/PixCZ/haluz/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "21462226b677b5d9df9b94046507530bcd5ad102aea665ceea997b264f8b9836"
  license "GPL-3.0-or-later"
  head "https://github.com/PixCZ/haluz.git", branch: "main"

  bottle do
    root_url "https://github.com/PixCZ/haluz/releases/download/v0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "823012b65dee7b12405a01feb8cbf25257750442494f46d231ccbf88ebd10b90"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked"
    bin.install "target/release/haluz", "target/release/haluz-setup"
  end

  def caveats
    <<~EOS
      To register haluz in your detected AI clients (GitHub Copilot, OpenCode, Claude, Antigravity, Cursor, Codex, etc.):
        haluz-setup setup

      To verify the OS kernel read-only / no-network / no-exec sandbox:
        haluz sandbox-check
    EOS
  end

  test do
    assert_match "haluz #{version}", shell_output("#{bin}/haluz --version")
    assert_match "haluz-setup #{version}", shell_output("#{bin}/haluz-setup --version")
    assert_match "sandbox-check", shell_output("#{bin}/haluz --help 2>&1")
  end
end
