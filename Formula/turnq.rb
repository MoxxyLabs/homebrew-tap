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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.56/turnq-v0.1.0-alpha.56-aarch64-apple-darwin.tar.gz"
      sha256 "648d457b352ebd7eea3e4b55326ab2364011ddcf728cbd9ad744522b79c900e4"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.56/turnq-v0.1.0-alpha.56-x86_64-apple-darwin.tar.gz"
      sha256 "fc03c88dca56bdf91b9fa6fd7ef245a0ed8199bdbbb0925e72a2fc7e053948c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.56/turnq-v0.1.0-alpha.56-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c437ef2396e280d0cfa8e84c9e59b2726c6c582f7762d24a2b2624a29701165"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.56/turnq-v0.1.0-alpha.56-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b22997e1e830bb551eb909e9b64e868f0a33f06d644177552a4f2dc5b015313b"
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
