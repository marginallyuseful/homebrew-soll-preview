class SollPr240 < Formula
  desc "Soll preview build (PR #240)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.240.466caee3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-240-466caee3/soll-pr-240-macos-arm64"
    sha256 "b90398feb839f7fe4fbea5f22bc75a9eef8749472875f60e5d121e3fbd307a02"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-240-466caee3/soll-pr-240-linux-arm64"
      sha256 "e09f51fc1be69bbe88c663f2030c2bda270a58fb0247fb2e53df7e4f6362e64e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-240-466caee3/soll-pr-240-linux-x64"
      sha256 "393a4a52468a54beacf82c211f20563bfdbfe3dd1ccd9452dd2755c731d58bea"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-240"
  end

  def caveats
    <<~EOS
      Experimental build from PR #240.
      Do not use in production. The binary is installed as
      `soll-pr-240` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-240", "--help"
  end
end
