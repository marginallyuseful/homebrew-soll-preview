class SollPr170 < Formula
  desc "Soll preview build (PR #170)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.170.65faebd1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-65faebd1/soll-pr-170-macos-arm64"
    sha256 "68936bd4642f068817d3d942806d1abcc94dbccb8b287aefc8327d005f508a23"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-65faebd1/soll-pr-170-linux-arm64"
      sha256 "d8d9a066e34c39707eb3f6b2eafefcb4b91c73b1cd8a7f6d88db2477ab1e8379"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-170-65faebd1/soll-pr-170-linux-x64"
      sha256 "93f795a006e94b99fef61f3e333cbbbd4f9d49a44f916b222160fdb02b0a204c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-170"
  end

  def caveats
    <<~EOS
      Experimental build from PR #170.
      Do not use in production. The binary is installed as
      `soll-pr-170` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-170", "--help"
  end
end
