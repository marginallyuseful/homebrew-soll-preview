class SollPr325 < Formula
  desc "Soll preview build (PR #325)"
  homepage "https://github.com/marginallyuseful/soll"
  version "0.0.0-pr.325.4ce5a0e3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-4ce5a0e3/soll-pr-325-macos-arm64"
    sha256 "6803da526072ffe7423e5633d523bb21ff138538eeb4540180c70a8e5f0628cb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-4ce5a0e3/soll-pr-325-linux-arm64"
      sha256 "b81e85fc9bd6daecac85a1207f552fb42955ad907c810b71f7b4424abd4fdfef"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-soll-preview/releases/download/pr-325-4ce5a0e3/soll-pr-325-linux-x64"
      sha256 "d5b425fb14fd9016bede4dba72d4c339cf9beadb884dc1365cbea6877b403708"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll-pr-325"
  end

  def caveats
    <<~EOS
      Experimental build from PR #325.
      Do not use in production. The binary is installed as
      `soll-pr-325` so it does not collide with stable `soll`.
    EOS
  end

  test do
    system "#{bin}/soll-pr-325", "--help"
  end
end
