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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.60/turnq-v0.1.0-alpha.60-aarch64-apple-darwin.tar.gz"
      sha256 "3d76be989bf2632d0dc73c76f27d2936c9dea34c30d5d74734f7820174ca695f"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.60/turnq-v0.1.0-alpha.60-x86_64-apple-darwin.tar.gz"
      sha256 "dade7ff49f25606bf0bc286b8f92a5c0cf1fcec6f2c7292c52700f04aa721600"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.60/turnq-v0.1.0-alpha.60-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2be27ef59dd4692936739b4c77ee56209736219377d70df9d6bceabe80c48f5f"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.60/turnq-v0.1.0-alpha.60-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc5d49bd3306ae2fc3ebe732bff41e06580b1384aa846d31981c7409d937b936"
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
