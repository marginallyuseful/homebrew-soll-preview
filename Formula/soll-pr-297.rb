class SollPr297 < Formula
  desc "Soll preview build (PR #297)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.297.00abbbfe"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-00abbbfe/soll-pr-297-macos-arm64"
    sha256 "5558cb1b9d7c6c8a1945e972d885af5221ae9ba7b62f4530c48c3e3ede0620e7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-00abbbfe/soll-pr-297-linux-arm64"
      sha256 "db12495eb9d228c4aa3d056a5daf80a3c19e0fd898814f96085d4f66faddb04b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-297-00abbbfe/soll-pr-297-linux-x64"
      sha256 "6d1ce4780f6caf902fbe39b5164196227261ae1872b03c79f4578d6f519c81df"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-297"
  end

  def caveats
    <<~EOS
      Experimental build from PR #297.
      Do not use in production. The binary is installed as
      `soll-pr-297` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-297", "--help"
  end
end
