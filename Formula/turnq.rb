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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.81/turnq-v0.1.0-alpha.81-aarch64-apple-darwin.tar.gz"
      sha256 "c3453f8b43ab7ce3c85c5ec60204174740ea3f9791bd847f96582453ce2da311"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.81/turnq-v0.1.0-alpha.81-x86_64-apple-darwin.tar.gz"
      sha256 "7f9d444a6f5a238d04a7de169dabb10dd7e234171b86ea5c7b2c2bade5f6cf98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.81/turnq-v0.1.0-alpha.81-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d96a35a3ed0ed4004735e6147717e22c336088d9f86b9c7e96b7c229d5e371d"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.81/turnq-v0.1.0-alpha.81-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f880987a51087685fe04409f3dad5a5696209de73387246cffb6236b5c22404"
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
