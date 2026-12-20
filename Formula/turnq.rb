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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.74/turnq-v0.1.0-alpha.74-aarch64-apple-darwin.tar.gz"
      sha256 "69262096e8a2a09949c18b3fe9c12ffdaaf1f0661770a9e81bd9243292958fab"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.74/turnq-v0.1.0-alpha.74-x86_64-apple-darwin.tar.gz"
      sha256 "2d9ce2d084203960531567af700432d8ef92f8c9e89bf3162d4be9776ffc0cdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.74/turnq-v0.1.0-alpha.74-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cde834426cf318073edffebeab7a7bf9ce4fabe9538d819f0338e63d206608d4"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.74/turnq-v0.1.0-alpha.74-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "42c8227a93ea5303963247fd0bdf9ece007e26bb5d0f8de63eeca44bcf2c0021"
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
