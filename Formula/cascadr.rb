class Cascadr < Formula
  desc "Cost-ordered fail-open LLM provider cascade"
  homepage "https://github.com/Barnett-Studios/cascadr"
  version "0.3.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cascadr/releases/download/v0.3.3/cascadr-aarch64-apple-darwin.tar.gz"
      sha256 "43e2afb46ed72a3921595ec3f418cb4c93b33d976c8a79def2aee39340bcc4d5"
    else
      url "https://github.com/Barnett-Studios/cascadr/releases/download/v0.3.3/cascadr-x86_64-apple-darwin.tar.gz"
      sha256 "f33dccacbd26e71ea284a90c4fc4ca44a1268d74336e0abc7b069ebc496b2ae8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cascadr/releases/download/v0.3.3/cascadr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "529a436093d84ec7d36088d7d188bf4028e7b6eac5776877cfa4a9845ecffea7"
    else
      url "https://github.com/Barnett-Studios/cascadr/releases/download/v0.3.3/cascadr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8abe820e09f93fd57ab327aa33296fa4da01209369d355203e6f5706b43e61a"
    end
  end

  def install
    bin.install "cascadr"
  end

  test do
    system "#{bin}/cascadr", "--help"
  end
end
