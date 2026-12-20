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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.73/turnq-v0.1.0-alpha.73-aarch64-apple-darwin.tar.gz"
      sha256 "ec43ff0ca291d5352c53253b43f0c98fee6f14b4951ef706a19888b0fb2dfbb0"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.73/turnq-v0.1.0-alpha.73-x86_64-apple-darwin.tar.gz"
      sha256 "58945d3fc8d6f010d35dac173552e62e8113f1deb3d96aa2dcca1537ddaec523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.73/turnq-v0.1.0-alpha.73-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5922c83e91998506efcf74587549fcb9e6f5ffd0bb70bfd41d50545424e04c41"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.73/turnq-v0.1.0-alpha.73-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e95e58cee3d4aa9d9b8057c13ac19ba7cd2cd3fa5a78071aea6f927a0c6ea120"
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
