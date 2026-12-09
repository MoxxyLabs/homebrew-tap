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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.57/turnq-v0.1.0-alpha.57-aarch64-apple-darwin.tar.gz"
      sha256 "882214585d6bd74c7dd6411a4abb2771bea44823960c23e3162a2e27e89a86c5"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.57/turnq-v0.1.0-alpha.57-x86_64-apple-darwin.tar.gz"
      sha256 "df03bb67eb3956552a76e476253f9d5c006729302a1a4411cf0f22743bdd12f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.57/turnq-v0.1.0-alpha.57-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88140af1a37e4034ccde8f9ac0d6abe6a1640f6dd9ae564e92e1894be1a7949f"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.57/turnq-v0.1.0-alpha.57-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "743f864f4be50dfe9837c427e4d7bf483c267481e983dba4833582c39c771ec6"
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
