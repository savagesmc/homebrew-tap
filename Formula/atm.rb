class Atm < Formula
  desc "Agentic Tmux Manager - monitor and control AI coding agents across local and remote tmux sessions"
  homepage "https://github.com/savagesmc/atm"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/savagesmc/atm/releases/download/v0.1.0/atm-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2244ba14de66ec0efda6ff3f8c080198d922f9e332f6e34adb7c32e0e8eb3a52"
    else
      url "https://github.com/savagesmc/atm/releases/download/v0.1.0/atm-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "310348f6775d6e4a67449189c07098626a729613793ece2b2b8d84d01bee1069"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/savagesmc/atm/releases/download/v0.1.0/atm-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b51c3188953cf16891558d559a0d9b9861a6b448782495169ec0d022128aa91"
    else
      url "https://github.com/savagesmc/atm/releases/download/v0.1.0/atm-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a5c78344d73c0b97169c694df57999cef6208895fbb7931158b808f196ded15"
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
