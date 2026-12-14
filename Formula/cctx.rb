class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.4.2"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.2/cctx-darwin-arm64.tar.gz"
      sha256 "5e437176bd405b91cc6dbe0eb38a4b6e619228f0704c66475b83b75b44c8ab52"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.2/cctx-darwin-amd64.tar.gz"
      sha256 "36d822e71b05f7094f286284764204195295436a30f987574bb2e17442315c73"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.2/cctx-linux-arm64.tar.gz"
      sha256 "a8e763def600a0ae2500423ea74123b5e56533d684071afadaedd1bb7983e95c"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.2/cctx-linux-armv7.tar.gz"
      sha256 "dee0bcca863661dfa88748228dc07e0cb34e8816f3ddc1624914b38ee3238af6"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.2/cctx-linux-amd64.tar.gz"
      sha256 "1555138056e0b36adc45c90cc8b83988045cb062010b8c2512b924247d66b11f"
    end
  end

  def install
    bin.install Dir["cctx-*"].first => "cctx"
  end

  def caveats
    <<~EOS
      Switching profiles needs cctx's shell function. Add this line to
      ~/.zshrc or ~/.bashrc, then open a new terminal:
        eval "$(cctx init)"
    EOS
  end

  test do
    assert_match "Version: v#{version}", shell_output("#{bin}/cctx version")
  end
end
