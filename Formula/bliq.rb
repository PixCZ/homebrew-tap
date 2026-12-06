class Bliq < Formula
  desc "Lightweight Metal-accelerated Quake-style drop-down terminal for macOS"
  homepage "https://github.com/PixCZ/bliq"
  url "https://github.com/PixCZ/bliq/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "087cc270381ed41d85aa3c72b9bfdd0d078435e7f8abd61ba668d5eeddcd4976"
  license "GPL-3.0-or-later"
  head "https://github.com/PixCZ/bliq.git", branch: "main"

  bottle do
    root_url "https://github.com/PixCZ/bliq/releases/download/v0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cb5bc0bc9341c7ab672cf64295fae49293365990e68f383269ac1cb6b9a2af74"
  end

  depends_on :macos
  depends_on "rust" => :build

  def install
    system "cargo", "build", "--release", "--locked"
    system "scripts/bundle-app.sh",
           "--binary", "target/release/bliq",
           "--out", prefix/"bliq.app",
           "--version", version.to_s
    bin.install_symlink prefix/"bliq.app/Contents/MacOS/bliq"
  end

  service do
    run [opt_prefix/"bliq.app/Contents/MacOS/bliq", "--hidden"]
    keep_alive successful_exit: false
    process_type :interactive
  end

  def caveats
    <<~EOS
      To add bliq to /Applications and Spotlight (bliq repoints the alias after `brew upgrade`):
        osascript -e 'tell application "Finder" to make alias file to POSIX file "#{opt_prefix}/bliq.app" at POSIX file "/Applications"'

      To start bliq hidden in the background automatically at login:
        brew services start bliq

      For password-field / Secure Input support, open Settings (Cmd+,) -> Hotkey
      to install the macOS Quick Action (uses #{HOMEBREW_PREFIX}/bin/bliq).
    EOS
  end

  test do
    assert_match "bliq #{version}", shell_output("#{bin}/bliq --version")
    assert_predicate prefix/"bliq.app/Contents/Info.plist", :exist?
    assert_predicate prefix/"bliq.app/Contents/Resources/AppIcon.icns", :exist?
  end
end
