class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.53"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.53/s3ctl-darwin-arm64.tar.gz"
      sha256 "79b02ab72dfb81b08ef4f70eeaa7abc377ca0f6ba793718bf0c520cb1d0989c7"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.53/s3ctl-darwin-amd64.tar.gz"
      sha256 "f4c78f7acbc372c279052048057588c651f4218c139ea2350f4d4d01fdf508a7"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.53/s3ctl-linux-arm64.tar.gz"
      sha256 "9a54eee6e55f39c5230a7b66bdd9372cb9722dc1aed4ac98054bf16cff32d896"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.53/s3ctl-linux-armv7.tar.gz"
      sha256 "2c6fb90a62afa82de9e27456455732c20da2460c2549a8efe585eda996599045"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.53/s3ctl-linux-amd64.tar.gz"
      sha256 "bb2d212cdcfbe0314e4c6b2f94683cb0d8f155382b90f283e5367033c0d10cde"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
