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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.32/turnq-v0.1.0-alpha.32-aarch64-apple-darwin.tar.gz"
      sha256 "57b9ea585744031a73366a780bda6d302cca64a42e5fe6d58b48d45c03a74090"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.32/turnq-v0.1.0-alpha.32-x86_64-apple-darwin.tar.gz"
      sha256 "1823840678e02b7ea75ff1336f01c65df6065bef597e66668dcf5327cf8a0142"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.32/turnq-v0.1.0-alpha.32-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db9650f3451f272498e414a5cc95e6c1fd0488de95b15de44093cf4aef550e4c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.32/turnq-v0.1.0-alpha.32-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06ab95d2b8816604856471ed5ef6c941cd220b51792b615e9a48590bcc446edf"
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
