class Banderole < Formula
  desc "Makes one executable from a Node.js project"
  homepage "https://github.com/zhom/banderole"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zhom/banderole/releases/download/v0.5.0/banderole-aarch64-apple-darwin.tar.gz"
      sha256 "c6858b2cfcec20099dbbfb86f921658ce6f40b69521d8a3c28123e38f7f23737"
    end
    on_intel do
      url "https://github.com/zhom/banderole/releases/download/v0.5.0/banderole-x86_64-apple-darwin.tar.gz"
      sha256 "08353f18692073ef5e0f3561a01a5044158f7bba4d9bf949a878b9093fe0f145"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zhom/banderole/releases/download/v0.5.0/banderole-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe761c1ba44e2870e570a4892c94944d5d976008b0c12c13e8d59937c863ca9b"
    end
    on_intel do
      url "https://github.com/zhom/banderole/releases/download/v0.5.0/banderole-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2860ffcd9b85e8459dbf5e544012f68298fa8838eae0f325f7d8dfcd901f7f88"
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
