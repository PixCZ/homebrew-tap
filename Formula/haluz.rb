class Haluz < Formula
  desc "Stateless, sandboxed ripgrep + Tree-sitter type-aware MCP server"
  homepage "https://github.com/PixCZ/haluz"
  url "https://github.com/PixCZ/haluz/archive/refs/tags/v0.2.11.tar.gz"
  sha256 "3ed583740c6127d5a96eabc9608fd81bbfd90599a9643ba3711ab6e90a9ba31a"
  license "GPL-3.0-or-later"
  head "https://github.com/PixCZ/haluz.git", branch: "main"

  bottle do
    root_url "https://github.com/PixCZ/haluz/releases/download/v0.2.11"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "bc2d344b44e412d0f49b8b5491a19efb9338358c7427c0209cda14717c281ecb"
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
