class SollPr202 < Formula
  desc "Soll preview build (PR #202)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.202.78574f93"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-78574f93/soll-pr-202-macos-arm64"
    sha256 "d7f0532a6133509b4f030dc5885949bc5a6f6980b30c41f93976a1e3f82da30b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-78574f93/soll-pr-202-linux-arm64"
      sha256 "2ad4138d607bd4a6a39fcd01951df266390f1d84eb19fb2b5b20c959c5adbc7c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-202-78574f93/soll-pr-202-linux-x64"
      sha256 "c1b2b7fc091a3d3a8d9837a904bc339a6ece79224cd84d490e7e9fceffc2693b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-202"
  end

  def caveats
    <<~EOS
      Experimental build from PR #202.
      Do not use in production. The binary is installed as
      `soll-pr-202` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-202", "--help"
  end
end
