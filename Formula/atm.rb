class Atm < Formula
  desc "Agentic Tmux Manager - monitor and control AI coding agents across local and remote tmux sessions"
  homepage "https://github.com/savagesmc/atm"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/savagesmc/atm/releases/download/v0.2.1/atm-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "feda8125f9220f1482cea26992ea95676a0e41d7fbbaf787ec0bba1c0da879a4"
    else
      url "https://github.com/savagesmc/atm/releases/download/v0.2.1/atm-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "e2665158cf0e0d3dc24d90b524bc338345d6d079086ec055a2300690d19351af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/savagesmc/atm/releases/download/v0.2.1/atm-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "22760e859d18506e22e5ddcb256a71dbe3a4b364adf1b565ee283cca83504e6d"
    else
      url "https://github.com/savagesmc/atm/releases/download/v0.2.1/atm-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c855f0ccad89156476a7e591303b752a7b3ef7c74000611828658aa23096a7b3"
    end
  end

  def install
    bin.install "atm"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atm --version")
  end
end
