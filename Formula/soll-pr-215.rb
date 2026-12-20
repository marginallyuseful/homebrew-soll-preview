class SollPr215 < Formula
  desc "Soll preview build (PR #215)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.215.49603678"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-49603678/soll-pr-215-macos-arm64"
    sha256 "4d8996ad01f4762bac2d415bc0b103c653bb33404a7af84e0dd0bf7ed193e04f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-49603678/soll-pr-215-linux-arm64"
      sha256 "0cbeece11ba07febd7a02c40aa3bbf4c35f41aaf63435a4ba6902ca2ffecc338"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-215-49603678/soll-pr-215-linux-x64"
      sha256 "4d51162be36090a6cdc1af4f7f8d09e6b1a69991a345661cc6f3a7e63f2a5a36"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-215"
  end

  def caveats
    <<~EOS
      Experimental build from PR #215.
      Do not use in production. The binary is installed as
      `soll-pr-215` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-215", "--help"
  end
end
