class Cxpak < Formula
  desc "Token-budgeted codebase context for LLMs"
  homepage "https://github.com/Barnett-Studios/cxpak"
  version "3.8.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.0/cxpak-aarch64-apple-darwin.tar.gz"
      sha256 "f89d4c151b4e38c41eabfe544ff696303413ee29a1ac88a7a835fdbe32d48b1d"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.0/cxpak-x86_64-apple-darwin.tar.gz"
      sha256 "1dc933e2efe368d6e757b4f1712d86c49f6c6bcf141b0d21bbf5ebd8b908b149"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.0/cxpak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b752db3167e23e13f8ff9a1930eb013cca879ef884b836895da029c160cbaf0"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.0/cxpak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e5ce1fdf016abb792e354bb4e87ada0f790882c692b950043ae3d2b6a4726869"
    end
  end

  def install
    bin.install "cxpak"
  end

  test do
    system "#{bin}/cxpak", "--help"
  end
end
