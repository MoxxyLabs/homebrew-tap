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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.33/turnq-v0.1.0-alpha.33-aarch64-apple-darwin.tar.gz"
      sha256 "facec2b349b692e3432e8b984a95f048e7638c7d4ec6d455f1148c0d55058e49"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.33/turnq-v0.1.0-alpha.33-x86_64-apple-darwin.tar.gz"
      sha256 "fc5306cdbe7084184d63a63a2abd6dfb4d24e6898ecc60030f6a920e9b61cc46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.33/turnq-v0.1.0-alpha.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1d60db7eb246a7474bc8fe47d920daca853b39f9c3ed947a7b63e81bfb58a37"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.33/turnq-v0.1.0-alpha.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c67cb62994dea4d9970fc53f44b0be4a5264ec25857a232326a690f4306c005"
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
