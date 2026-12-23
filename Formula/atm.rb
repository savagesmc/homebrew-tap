class Atm < Formula
  desc "Agentic Tmux Manager - monitor and control AI coding agents across local and remote tmux sessions"
  homepage "https://github.com/savagesmc/atm"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/savagesmc/atm/releases/download/v0.2.2/atm-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "be1e9efac196966425f858d5c8c46c453e39c0849ffe63bdcd1dc1b0c9e2fff9"
    else
      url "https://github.com/savagesmc/atm/releases/download/v0.2.2/atm-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "91056b89fd7b7d42ad71990a8e45873bff98bf3fa47b5f002a75aca83bf27d21"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/savagesmc/atm/releases/download/v0.2.2/atm-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4affaad8a540e130664c7bb9ae0794515dad1db320f5c63997b1d44908944fe0"
    else
      url "https://github.com/savagesmc/atm/releases/download/v0.2.2/atm-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba0375a619116eb1d2c218982d0e080b8173d9bf7819cb1a49dbcc390d51ec66"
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
