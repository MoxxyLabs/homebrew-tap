class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "llama.cpp"
  depends_on "rtk"

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.76/turnq-v0.1.0-alpha.76-aarch64-apple-darwin.tar.gz"
      sha256 "a3d437811dac73a550675bd1118aabb61191729eed0aa42a5335741fdd515db2"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.76/turnq-v0.1.0-alpha.76-x86_64-apple-darwin.tar.gz"
      sha256 "9710a6c8dfc2c6300a760ecab99c1c36a94e1201f942a9757895f668694da4ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.76/turnq-v0.1.0-alpha.76-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e063d97bdc844768ed6ba1015ceb0c8cab9f38a0edb5ed75b34615e26ba3b5fb"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.76/turnq-v0.1.0-alpha.76-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a7bdd915d0cc99380e52b80df0ee3b405fd55b545f3420c97a423d0bbb79eaa"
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
