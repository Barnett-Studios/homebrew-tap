class Cxpak < Formula
  desc "Token-budgeted codebase context for LLMs"
  homepage "https://github.com/Barnett-Studios/cxpak"
  version "3.8.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.2/cxpak-aarch64-apple-darwin.tar.gz"
      sha256 "9f35d7b20748bc96f1700a3fd412a22ac9da008afe9dc21ea4851354eda21e74"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.2/cxpak-x86_64-apple-darwin.tar.gz"
      sha256 "cbeda4bd0c2ff7530497e8fb2f8cf36a7ed133201cf006bed68a755acd265aaa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.2/cxpak-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d1d979496701758beaf20e379935d58ccfee958ef5b14f7fb237ff7ef6dd692"
    else
      url "https://github.com/Barnett-Studios/cxpak/releases/download/v3.8.2/cxpak-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34ec12c591811566a7e1e9b4f03f1cb7bc51daa878f2e6e54de1ed9b4fc0c8b5"
    end
  end

  def install
    bin.install "cxpak"
  end

  test do
    system "#{bin}/cxpak", "--help"
  end
end
