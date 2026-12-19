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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.70/turnq-v0.1.0-alpha.70-aarch64-apple-darwin.tar.gz"
      sha256 "3980f26d0b578712b7fdd21abf55b1ae4cb30c772d29af26acc8f320c82cb1e1"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.70/turnq-v0.1.0-alpha.70-x86_64-apple-darwin.tar.gz"
      sha256 "f9b3c078d7d16163ba05dc919f8e8fd2405a67bf06fbc30ad9dc2d56af5f693f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.70/turnq-v0.1.0-alpha.70-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9f5fd926f2f62571c5330643f5d2504b9995b8ebd458becd93259f2edf65574"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.70/turnq-v0.1.0-alpha.70-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "649c458d8dac17dc27708d351cb0ee2e16e8a254d1620f4d68906feeeb769450"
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
