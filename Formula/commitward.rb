class Commitward < Formula
  desc "Deterministic, fail-open HITL gate for high-stakes agentic commits"
  homepage "https://github.com/Barnett-Studios/commitward"
  version "0.3.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.3.5/commitward-aarch64-apple-darwin.tar.gz"
      sha256 "75e5e3b4157aacf87068f10173b95197e7e2781358bbc9effc07f5c2a1c85a9b"
    else
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.3.5/commitward-x86_64-apple-darwin.tar.gz"
      sha256 "88742afd45b87b14200075403874877a1975150706cd55e3ec930f6376ae7793"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.3.5/commitward-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8803eb6606172be06c8870a45a30ae77f026345760a9d42cb0ac84fb3c886223"
    else
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.3.5/commitward-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ee3b2d54fb54bae710255243299643c5f3df3e5d94f9c40cf44588dc8cf9834"
    end
  end

  def install
    bin.install "commitward"
  end

  test do
    system "#{bin}/commitward", "--help"
  end
end
