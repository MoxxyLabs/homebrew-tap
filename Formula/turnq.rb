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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.48/turnq-v0.1.0-alpha.48-aarch64-apple-darwin.tar.gz"
      sha256 "0154d7063370d65b73ef41f19c517108ffcc3131048a8b26c8b0d7c452b4b4d9"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.48/turnq-v0.1.0-alpha.48-x86_64-apple-darwin.tar.gz"
      sha256 "73ee6f851a4da0a797fd130cfd687cc14fc8efb4969e44fa425571f75bb78ad2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.48/turnq-v0.1.0-alpha.48-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4908263c2f45f58b69bbd86936108738512110fd9a7946adb7174fae17a0635"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.48/turnq-v0.1.0-alpha.48-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "758d8cd2bfb4d169387eb08e827c96610e380a3524559a0fb4d3724305035176"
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
