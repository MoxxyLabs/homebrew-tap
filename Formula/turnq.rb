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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.54/turnq-v0.1.0-alpha.54-aarch64-apple-darwin.tar.gz"
      sha256 "87f66db3dbf872a8bc9086c7a7e35a8bfc278ce9b06ecbb1119d64493b47b9b6"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.54/turnq-v0.1.0-alpha.54-x86_64-apple-darwin.tar.gz"
      sha256 "2998f0a013ca735197c1e1a35d20ef6528cf700870d8a6d75ced94d6e88f4499"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.54/turnq-v0.1.0-alpha.54-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e05dd0dc378c1777bed3242df9f754016ab6eb237f644a76b26ac7f8eafe992"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.54/turnq-v0.1.0-alpha.54-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7464443898f01227aa528bb63070b620cf7c2ecde3fa5c430c740cd32b6a0194"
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
