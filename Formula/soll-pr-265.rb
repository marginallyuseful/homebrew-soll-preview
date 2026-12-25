class SollPr265 < Formula
  desc "Soll preview build (PR #265)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.265.197030c1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-197030c1/soll-pr-265-macos-arm64"
    sha256 "5b162a4acbeb7dfbfc996c6330427b0c74fd88b15cc95df4e49f2cdfc9390deb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-197030c1/soll-pr-265-linux-arm64"
      sha256 "cd27b390284069dd2695fc3b066afd8d445b414be38ce43801749c3b5acba0db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-265-197030c1/soll-pr-265-linux-x64"
      sha256 "7a5f042c7e943b2a562953bdb11f21a4d196e5e166c2113c40d1fc94b6d9bd25"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-265"
  end

  def caveats
    <<~EOS
      Experimental build from PR #265.
      Do not use in production. The binary is installed as
      `soll-pr-265` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-265", "--help"
  end
end
