class Cctx < Formula
  desc "Switch Claude Code between profiles, one terminal at a time"
  homepage "https://github.com/netspeedy/cctx"
  version "0.4.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.1/cctx-darwin-arm64.tar.gz"
      sha256 "d97e3a4a00606d1aa15ba85645d13b9c7416887c01686e5c5ca0344ca04277f9"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.1/cctx-darwin-amd64.tar.gz"
      sha256 "a58d554b34800068d043cc6dd338286ba2f99d677641b2891f38ebd6e191c230"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.1/cctx-linux-arm64.tar.gz"
      sha256 "2318660918404b1e29ef0ca04056efc7cd4c0a7099c24c94f50e305048776d99"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.1/cctx-linux-armv7.tar.gz"
      sha256 "cfe5aaa3eb0b4863c82657c538afd273ddee05d25b221d15fdebfa3cd3c17c52"
    else
      url "https://github.com/netspeedy/cctx/releases/download/v0.4.1/cctx-linux-amd64.tar.gz"
      sha256 "1d07c51229721544903d858e93a959cb1cbc558bf5fdac5489f081bc14ae720a"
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
