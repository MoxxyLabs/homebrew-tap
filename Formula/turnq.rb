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
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.16/turnq-v0.1.0-alpha.16-aarch64-apple-darwin.tar.gz"
      sha256 "4691bd87a18942ede3b49775c770793df22fbe92c46bda125a2cff5b28986a07"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.16/turnq-v0.1.0-alpha.16-x86_64-apple-darwin.tar.gz"
      sha256 "d4f93456b716694d57bbb48570aae452341699891ff087dc7165dd0ddfaa03c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.16/turnq-v0.1.0-alpha.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2b2724d8ceab0948155796816b18cd62524393bd07d2939f76c0133fdc84cef"
    end
    on_intel do
      url "https://github.com/MoxxyLabs/TurnQ/releases/download/v0.1.0-alpha.16/turnq-v0.1.0-alpha.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc23b49387639db360d9467d6d7c53240d44bb97dad38f4b9b0ecd14a709dde4"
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
