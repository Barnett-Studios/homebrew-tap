class Cxpak < Formula
  desc "Token-budgeted codebase context for LLMs"
  homepage "https://github.com/Barnett-Studios/cxpak"
  version "3.9.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.9.1/cxpak-aarch64-apple-darwin.tar.gz"
      sha256 "06983a2b6acedf91c38a8ee0cdc012b131436e2003ab2f5dc988990aa051710c"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.9.1/cxpak-x86_64-apple-darwin.tar.gz"
      sha256 "69c0bd18514b91225c84104a236cbf229287cc08d326586cb3051145800d9e32"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.9.1/cxpak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b23f4e3330b2ed6863925ac67d83f6d7620411dc55e1487733767bde51ab81e"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.9.1/cxpak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfb1f95cf38b1eed99e0817668791ec227c0664cadb849a0fea5f80a062b710c"
    end
  end

  def install
    bin.install "cxpak"
  end

  test do
    system "#{bin}/cxpak", "--help"
  end
end
