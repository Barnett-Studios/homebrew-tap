class Commitward < Formula
  desc "Deterministic, fail-open HITL gate for high-stakes agentic commits"
  homepage "https://github.com/Barnett-Studios/commitward"
  version "0.4.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.4.1/commitward-aarch64-apple-darwin.tar.gz"
      sha256 "ae2cbd01892f2074eceb78c5bbf5fd4b364c7811fa83eeb5b58d5f6aa3dadcdb"
    else
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.4.1/commitward-x86_64-apple-darwin.tar.gz"
      sha256 "cadf0eb1a43f895cd4954d8f1922e90bd7067cc0bec65272fdc0c4c1c43eaee7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.4.1/commitward-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f440aa5f3f3eb7ee03146cd50e085dc1009bc5bc0f60fb6a99ed0711436a815"
    else
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.4.1/commitward-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1fb9eac45d7979b8ec593bec677496aced3bb2eef5dc0c48507135aab6f1b136"
    end
  end

  def install
    bin.install "commitward"
  end

  test do
    system "#{bin}/commitward", "--help"
  end
end
