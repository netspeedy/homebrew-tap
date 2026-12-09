class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.4.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.0/cctx-darwin-arm64.tar.gz"
      sha256 "55d4e37f3be5de1878cab49fb2615a0c55171b6bfad9b75e1deb88485cd53c10"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.0/cctx-darwin-amd64.tar.gz"
      sha256 "b66f7c0de1240d800c2427d6b56228f20b6e229ab1c3442764bb68008625cdbf"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.0/cctx-linux-arm64.tar.gz"
      sha256 "d5660cdcb9076f8289066ec53c4dcf903a3cc88554c962f0d8e87523b6fab1eb"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.0/cctx-linux-armv7.tar.gz"
      sha256 "ca0eda6a5715f09fba457dbd1e4394f98cd775d330b634bf7915445b08006261"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.0/cctx-linux-amd64.tar.gz"
      sha256 "a2a37a40be79b102f53611ced3fa7ca61ae6f544ada68a2980691279397710c4"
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
