class Cascadr < Formula
  desc "Cost-ordered fail-open LLM provider cascade"
  homepage "https://github.com/Barnett-Studios/cascadr"
  version "0.3.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cascadr/releases/download/v0.3.4/cascadr-aarch64-apple-darwin.tar.gz"
      sha256 "7fe2e498f18c2dbcaa1f976489bf99fbaf9a0df9e2cf61fcd4289cc124aade30"
    else
      url "https://github.com/Barnett-Studios/cascadr/releases/download/v0.3.4/cascadr-x86_64-apple-darwin.tar.gz"
      sha256 "5061d9c472321712c3e9727fa4325c6b551a09c30dcc6bdd49fe291f82aa9745"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Barnett-Studios/cascadr/releases/download/v0.3.4/cascadr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45085e98dcf6751a59f404a5912fd58d3ca9dba326f1e7c5070f80c15b723282"
    else
      url "https://github.com/Barnett-Studios/cascadr/releases/download/v0.3.4/cascadr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7a58632e1d61ffcbc887368ac7ee67abd2577f0c1045da498808773ea4c266e"
    end
  end

  def install
    bin.install "cascadr"
  end

  test do
    system "#{bin}/cascadr", "--help"
  end
end
