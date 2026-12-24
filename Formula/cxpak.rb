class Cxpak < Formula
  desc "Token-budgeted codebase context for LLMs"
  homepage "https://github.com/Barnett-Studios/cxpak"
  version "3.9.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.9.0/cxpak-aarch64-apple-darwin.tar.gz"
      sha256 "d543e20fe74be4b34f8c8d8e3cae021bd9796356f8f8207542150bb6a1844ce7"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.9.0/cxpak-x86_64-apple-darwin.tar.gz"
      sha256 "0cab403c6a841405a09d8bd7eb3e6c9fe2ae7bbc219994432fe348559bb50d52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.9.0/cxpak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88b7d700991277ff8f63472dc8d1a672eb7e4f6ef4c1dd4c5028065ee255173d"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.9.0/cxpak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd103aad42a3875d528ca3d44ac2817d9a5697b405262227e7ff1bd10f14a6fd"
    end
  end

  def install
    bin.install "cxpak"
  end

  test do
    system "#{bin}/cxpak", "--help"
  end
end
