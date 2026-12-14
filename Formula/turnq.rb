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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.64/turnq-v0.1.0-alpha.64-aarch64-apple-darwin.tar.gz"
      sha256 "6caee4bf3cbe906179475aa568f6bd2e5d3d956891a36d14f72000be6158a897"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.64/turnq-v0.1.0-alpha.64-x86_64-apple-darwin.tar.gz"
      sha256 "b2596eb2a190ede4c8008050ec50038abf52b897ac07b06bb00d38229ae9c7c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.64/turnq-v0.1.0-alpha.64-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54bcd5c3d32d49eaf9d8844c072c4c03bdb71cfb517f5e97dd6bc197c2359cec"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.64/turnq-v0.1.0-alpha.64-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81b4aa7fd48e295f5839c6fce21fa2d261fe0dad41dd68c8ff2bda09a075a0c6"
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
