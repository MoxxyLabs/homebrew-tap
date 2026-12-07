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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.31/turnq-v0.1.0-alpha.31-aarch64-apple-darwin.tar.gz"
      sha256 "b3dcbdaa789130efcfa85037eb59cd966bb024b8c2352034004de18f4c10de7c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.31/turnq-v0.1.0-alpha.31-x86_64-apple-darwin.tar.gz"
      sha256 "481c0ce0ec2b0e6237ec2a247b3f4ca2a5958d78a7a985dd33f3ea8cd9484546"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.31/turnq-v0.1.0-alpha.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41ce6b5a38f147c56ca71d21d7bcc7c07967935fdc9702b0a4bdf09c95b807ff"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.31/turnq-v0.1.0-alpha.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c370a4c207a6a8523698d50a5ad219defb9f7f277397b2f992651b3aab31502a"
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
