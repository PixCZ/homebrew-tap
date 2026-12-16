class Haluz < Formula
  desc "Stateless, sandboxed ripgrep + Tree-sitter type-aware MCP server"
  homepage "https://github.com/PixCZ/haluz"
  url "https://github.com/PixCZ/haluz/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "60efe53d244d7ad414e63394ec4e0f99802e816ce796cbf9e01bad9cb167ff84"
  license "GPL-3.0-or-later"
  head "https://github.com/PixCZ/haluz.git", branch: "main"

  bottle do
    root_url "https://github.com/PixCZ/haluz/releases/download/v0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "72988c73b66039503b39993caefe104e5d93e1b088310cdcb943236c6f634dd5"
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
