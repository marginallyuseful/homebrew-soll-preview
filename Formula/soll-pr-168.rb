class SollPr168 < Formula
  desc "Soll preview build (PR #168)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.168.54476f93"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-54476f93/soll-pr-168-macos-arm64"
    sha256 "91404a5045b5799bda5dddca1288a69fc46987c0200185e35c4a83cd7cfa6c41"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-54476f93/soll-pr-168-linux-arm64"
      sha256 "f967968def64fb64e980703e0c1de154bb722c8771196d45c8491cd8ee2fdbbd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-168-54476f93/soll-pr-168-linux-x64"
      sha256 "9c91cb142b78890a25b947ac5a483eb58169b12b4a4a70f807853955bb6a236e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-168"
  end

  def caveats
    <<~EOS
      Experimental build from PR #168.
      Do not use in production. The binary is installed as
      `soll-pr-168` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-168", "--help"
  end
end
