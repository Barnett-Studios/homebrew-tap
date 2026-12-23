class Baseplate < Formula
  desc "Shared support crate for the Barnett Studios agentic-harness toolkit"
  homepage "https://github.com/Barnett-Studios/baseplate"
  version "0.4.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/baseplate/releases/download/v0.4.3/baseplate-aarch64-apple-darwin.tar.gz"
      sha256 "2c543647dfdb91d3267b1c246868764d97cb6013c0b83de308f8d63aaa95e9f9"
    else
      url "https://github.com/Barnett-Studios/baseplate/releases/download/v0.4.3/baseplate-x86_64-apple-darwin.tar.gz"
      sha256 "6c80d93f3cbfbfca01f8a5f987fefd3c37db3ad894f8771a98b9b13f7248262d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/baseplate/releases/download/v0.4.3/baseplate-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ebdb9f246ad8ca299c939fda5f92fa8f07b18a422dd1c7ce0b2c91c4117be6a"
    else
      url "https://github.com/Barnett-Studios/baseplate/releases/download/v0.4.3/baseplate-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b91ad69a32f52a74596b4efc1866fcaf56615276f33d25b952c9b3f91924ea8"
    end
  end

  def install
    bin.install "baseplate"
  end

  test do
    system "#{bin}/baseplate", "--help"
  end
end
