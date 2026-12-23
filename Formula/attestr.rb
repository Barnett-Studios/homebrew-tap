class Attestr < Formula
  desc "Promise-Theory verification: assess a turn's output against declared promises"
  homepage "https://github.com/Barnett-Studios/attestr"
  version "0.7.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/attestr/releases/download/v0.7.0/attestr-aarch64-apple-darwin.tar.gz"
      sha256 "24f8ba3b35cacbfb7e43253de8f7382ee349df9dd581ff3587001fc22d174676"
    else
      url "https://github.com/Barnett-Studios/attestr/releases/download/v0.7.0/attestr-x86_64-apple-darwin.tar.gz"
      sha256 "a88b053dfc5a6b80d671a790d35417e7034aaf9794eb7423daba56e23eb229e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/attestr/releases/download/v0.7.0/attestr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea0c841f8bb753b5c75143d4d86d77a82713e91fd9d280f0cb5fcc28048c4ea2"
    else
      url "https://github.com/Barnett-Studios/attestr/releases/download/v0.7.0/attestr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e97ff0f178431c11738a13a3cc5fc799ebaf8ab807cdc1f24797f3bb373964e1"
    end
  end

  def install
    bin.install "attestr"
  end

  test do
    system "#{bin}/attestr", "--help"
  end
end
