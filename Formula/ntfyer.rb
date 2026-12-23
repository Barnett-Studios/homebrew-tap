class Ntfyer < Formula
  desc "Fail-open attention signal (popup, chime, bell) for agent harnesses and scripts"
  homepage "https://github.com/Barnett-Studios/ntfyer"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/ntfyer/releases/download/v0.1.0/ntfyer-aarch64-apple-darwin.tar.gz"
      sha256 "1ccd4f33273c1cdff447834b826327f6392e97556c58299f704cc135345e4903"
    else
      url "https://github.com/Barnett-Studios/ntfyer/releases/download/v0.1.0/ntfyer-x86_64-apple-darwin.tar.gz"
      sha256 "0540fccf573d301d3ec81b3cdad5ee3433ea74b604f0bd0ca3e34457116a0f56"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/ntfyer/releases/download/v0.1.0/ntfyer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55524864d6b9cb3568db1c75d3211ba054d9a86b1bba6cb02c890f7087a919d2"
    else
      url "https://github.com/Barnett-Studios/ntfyer/releases/download/v0.1.0/ntfyer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00ed698359b832acb90c6e7c01420ff2d47c28718c64837f1f92a871f8a8d560"
    end
  end

  def caveats
    on_macos do
      <<~EOS
        The popup is compiled on first use and needs the Xcode Command Line Tools:
          xcode-select --install
        Then allow notifications for "ntfyer" when macOS asks.
      EOS
    end
  end

  def install
    bin.install "ntfyer"
  end

  test do
    system "#{bin}/ntfyer", "--help"
  end
end
