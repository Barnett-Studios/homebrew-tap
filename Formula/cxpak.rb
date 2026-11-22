class Cxpak < Formula
  desc "Token-budgeted codebase context for LLMs"
  homepage "https://github.com/Barnett-Studios/cxpak"
  version "3.8.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.1/cxpak-aarch64-apple-darwin.tar.gz"
      sha256 "c634b1f36dd8b784eb1dee3486dbb2aab6681c294f0e48018861fc8bb3b03b15"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.1/cxpak-x86_64-apple-darwin.tar.gz"
      sha256 "0e892082212a3f66deadd4e19fd58fbed2c499656bdd2c30e9149eed1ec8a1b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.1/cxpak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2683c623b4c85f181c518dfd8eefd70719245a8adf095c4be785207153d5f35b"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.1/cxpak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f4549cbedfc7362f1bb1ff62fa8565b51cc25b26138755c323304f6673644fdc"
    end
  end

  def install
    bin.install "cxpak"
  end

  test do
    system "#{bin}/cxpak", "--help"
  end
end
