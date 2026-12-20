class SollPr191 < Formula
  desc "Soll preview build (PR #191)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.191.25f28e52"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-25f28e52/soll-pr-191-macos-arm64"
    sha256 "845c9c44f644365845ef1e4ad5f3e3a267f46be74adcd993965615f3db70de07"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-25f28e52/soll-pr-191-linux-arm64"
      sha256 "29c65a378fb94f0b0fe714629909f2a74b2fa9175a754e8a48f1306e81c1ddc8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-191-25f28e52/soll-pr-191-linux-x64"
      sha256 "ef0406dc6b405895737d28bd1bb45755d76136efa05e97d193222def0ac6a010"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-191"
  end

  def caveats
    <<~EOS
      Experimental build from PR #191.
      Do not use in production. The binary is installed as
      `soll-pr-191` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-191", "--help"
  end
end
