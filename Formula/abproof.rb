class Abproof < Formula
  desc "Offline A/B change-validation harness for coding agents"
  homepage "https://github.com/Barnett-Studios/abproof"
  version "0.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/abproof/releases/download/v0.5.0/abproof-aarch64-apple-darwin.tar.gz"
      sha256 "baee0cf1ccfa8fd00b80a8815708bea587182317607b7cc25d1526c10690b770"
    else
      url "https://github.com/Barnett-Studios/abproof/releases/download/v0.5.0/abproof-x86_64-apple-darwin.tar.gz"
      sha256 "6fe7c00be6140328f9666ca5607abd3fda0fc4bda18487305e5461635c54f959"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/abproof/releases/download/v0.5.0/abproof-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb3ae704d7f7859388b876b2ccbd1ef5e0c6788eb0573e81cc466bba4c4f7f22"
    else
      url "https://github.com/Barnett-Studios/abproof/releases/download/v0.5.0/abproof-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a40d413a13acbf607e7a92a761ecdf6e2cd6c186dd8baa0239280ab57839593"
    end
  end

  def install
    bin.install "abproof"
  end

  test do
    system "#{bin}/abproof", "--help"
  end
end
