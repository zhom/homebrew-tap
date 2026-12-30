class Banderole < Formula
  desc "Makes one executable from a Node.js project"
  homepage "https://github.com/zhom/banderole"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zhom/banderole/releases/download/v0.4.0/banderole-aarch64-apple-darwin.tar.gz"
      sha256 "d4f2cc18cab20e7219f71d1ae48e685dbfee3a188c93668ec21f29b55e50c065"
    end
    on_intel do
      url "https://github.com/zhom/banderole/releases/download/v0.4.0/banderole-x86_64-apple-darwin.tar.gz"
      sha256 "9e7ff5ca9fe0e99a475e6410b7670fa13ad9fd07124a748166347714032c23d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zhom/banderole/releases/download/v0.4.0/banderole-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "308bffe27f118feabb56b4fadc8d354b1057ca0c4ae83dcf01eab15a7c3a43d0"
    end
    on_intel do
      url "https://github.com/zhom/banderole/releases/download/v0.4.0/banderole-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "206cbfa1576cd9c4387ca0f81dbfe640c71e8d8935a809b37799d02c5e2d7f7f"
    end
  end

  def install
    # banderole looks for the launcher in its own directory.
    libexec.install "banderole", "banderole-launcher"
    bin.install_symlink libexec/"banderole"
  end

  test do
    (testpath/"app/package.json").write '{"name":"app","main":"start.js"}'
    (testpath/"app/start.js").write 'console.log("bundled", process.argv[2])'
    ENV["XDG_CACHE_HOME"] = testpath/"cache"
    system bin/"banderole", "bundle", "app", "--output", "out"
    assert_equal "bundled test", shell_output("./out test").strip
  end
end
