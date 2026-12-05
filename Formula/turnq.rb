class Turnq < Formula
  desc "Local chat and coding terminal for KERN models"
  homepage "https://github.com/MoxxyLabs/TurnQ"
  license "MIT"

  head do
    url "https://github.com/MoxxyLabs/TurnQ.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.19/turnq-v0.1.0-alpha.19-aarch64-apple-darwin.tar.gz"
      sha256 "ee81b8e7ceefdea1f8e5620eb9111c7016ebb18a5b5fad90accac1448cacbaef"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.19/turnq-v0.1.0-alpha.19-x86_64-apple-darwin.tar.gz"
      sha256 "4c79508373c65afdacfc5128cdad3a3a6e0af4c7a97c13cf7041d8cc2e968796"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.19/turnq-v0.1.0-alpha.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "001aed2e23decb795236022fa1994d75b0036a563593fed0d0882ee15efdd88c"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.19/turnq-v0.1.0-alpha.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6308d2ddab732f7bc4377eb309026723a24ee9630ede68a5673303aba71c538b"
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
