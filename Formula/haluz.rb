class Haluz < Formula
  desc "Stateless, sandboxed ripgrep + Tree-sitter type-aware MCP server"
  homepage "https://github.com/PixCZ/haluz"
  url "https://github.com/PixCZ/haluz/archive/refs/tags/v0.2.15.tar.gz"
  sha256 "7f00a62cfc182c16437409c100fdf9cfe5da98595fcef15b1ced9dbcedc35475"
  license "GPL-3.0-or-later"
  head "https://github.com/PixCZ/haluz.git", branch: "main"

  bottle do
    root_url "https://github.com/PixCZ/haluz/releases/download/v0.2.15"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5686a68e69667219f91a938af2235b34f2d71a1c0761887f65fcbe38d63301d9"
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
