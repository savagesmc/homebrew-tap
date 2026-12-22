class Atm < Formula
  desc "Agentic Tmux Manager - monitor and control AI coding agents across local and remote tmux sessions"
  homepage "https://github.com/savagesmc/atm"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/savagesmc/atm/releases/download/v0.2.0/atm-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "629467b09a23fb8c70d4bdfc574237a81914274f2ab35c327f6720f18f9ef842"
    else
      url "https://github.com/savagesmc/atm/releases/download/v0.2.0/atm-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "9dab59b54b7d9b94043196a4c7d24b161a19851a0a402b8dee9a159478553827"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/savagesmc/atm/releases/download/v0.2.0/atm-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79c642ad5a981dce6633aa9826c46db487909f636ff4b19f541212006f42c411"
    else
      url "https://github.com/savagesmc/atm/releases/download/v0.2.0/atm-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63d60f6032ed87cbe7d5c856f7d5de49426c06fc913bcd40cfa357df90517355"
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
