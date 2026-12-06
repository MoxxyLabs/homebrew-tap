class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "llama.cpp"

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.25/turnq-v0.1.0-alpha.25-aarch64-apple-darwin.tar.gz"
      sha256 "88ec4c324922c524f1b9126804aa4854fdee675d9d71653e7128de7bbf08ca98"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.25/turnq-v0.1.0-alpha.25-x86_64-apple-darwin.tar.gz"
      sha256 "b4efa0b5e44a6a413b108c416229a8f5e0e6cc6cde4d3a69d3e0a2e6482654ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.25/turnq-v0.1.0-alpha.25-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd9d0f74f26e237536c3a2d22bdc7ed65730621f93877a05bab88e6b59db4402"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.25/turnq-v0.1.0-alpha.25-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "419564166d374da7542671c2dc55ed623a336fb13c12b6c16e66391ba1946aee"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args(path: "crates/turnq-cli")
    else
      bin.install "turnq"
    end
  end

  test do
    assert_match "turnq", shell_output("#{bin}/turnq --version")
  end
end
