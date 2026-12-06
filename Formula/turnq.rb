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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.27/turnq-v0.1.0-alpha.27-aarch64-apple-darwin.tar.gz"
      sha256 "133277c1e23062408fd7311202adc967e08b2739ecbb4a772eee1432ff4ba782"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.27/turnq-v0.1.0-alpha.27-x86_64-apple-darwin.tar.gz"
      sha256 "186695cce679ab8ab2ec78d960a2a04baab25d5d9182c18756d8029868df52cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.27/turnq-v0.1.0-alpha.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67a475b47d54605cf1f6f2109a39c2bb22150ffdd480727fd95aaa98423e76da"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.27/turnq-v0.1.0-alpha.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7dc38064589778fcf73241e8cfd90bce064af07b3e16ae7859ed5e5fe45ae43a"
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
