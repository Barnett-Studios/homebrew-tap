class Abproof < Formula
  desc "Offline A/B change-validation harness for coding agents"
  homepage "https://github.com/Barnett-Studios/abproof"
  version "0.4.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/abproof/releases/download/v0.4.3/abproof-aarch64-apple-darwin.tar.gz"
      sha256 "26820b611ad76bf24e65fe378458b1d7d326bcfe87a82757b36be18bf3b88e0b"
    else
      url "https://github.com/Barnett-Studios/abproof/releases/download/v0.4.3/abproof-x86_64-apple-darwin.tar.gz"
      sha256 "df339d8b4166d33ad12b149f6d72fc25e2f390bb4e49728aeaa60d11fad51aea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/abproof/releases/download/v0.4.3/abproof-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b50043f1447e091d020a90f8ff1e3abcb4dbf9a2939a383942e1f8255fb1bc5c"
    else
      url "https://github.com/Barnett-Studios/abproof/releases/download/v0.4.3/abproof-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c09c27c41f1737d6b7c5c1f82e631c4cbb9732245833ffb9c501c552accaeb3"
    end
  end

  def install
    bin.install "abproof"
  end

  test do
    system "#{bin}/abproof", "--help"
  end
end
