class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  depends_on "llama.cpp"

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.22/turnq-v0.1.0-alpha.22-aarch64-apple-darwin.tar.gz"
      sha256 "a5ee9c1249b579559a8966dd4a48fc06a95ef66381479dee8725c1a9cbba817c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.22/turnq-v0.1.0-alpha.22-x86_64-apple-darwin.tar.gz"
      sha256 "10f46295be28a9985904fa1710ce8434bea97277e196f3af6f9bb8006c7e975c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.22/turnq-v0.1.0-alpha.22-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9a892ce9e6a6c40d19b3eccbc3df67fb6c5721995df479880994168e6dbeeba3"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.22/turnq-v0.1.0-alpha.22-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5475a90d1f5c3e8e6dfd63bf6a4f2b663f32ca6620d40508653be06ac31c7e0"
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
