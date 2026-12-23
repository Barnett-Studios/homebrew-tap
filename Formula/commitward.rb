class Commitward < Formula
  desc "Deterministic, fail-open HITL gate for high-stakes agentic commits"
  homepage "https://github.com/Barnett-Studios/commitward"
  version "0.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.4.0/commitward-aarch64-apple-darwin.tar.gz"
      sha256 "d14138e17593b74f760643e0808cd76109941568da39f99dea11038bba242d53"
    else
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.4.0/commitward-x86_64-apple-darwin.tar.gz"
      sha256 "87bf51f91669d6fa78c78a15b3ee726d9c1ae19617a39f8cb18862cee94ca743"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.4.0/commitward-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "808a77a59978cffd87c4c66175ba92bca608ce71bb38a0141c4b73c57c31e971"
    else
      url "https://github.com/Barnett-Studios/commitward/releases/download/v0.4.0/commitward-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7eecd0e89b0c03382c5734fc21347debf16180b299239b924187bf32b5ce499"
    end
  end

  def install
    bin.install "commitward"
  end

  test do
    system "#{bin}/commitward", "--help"
  end
end
