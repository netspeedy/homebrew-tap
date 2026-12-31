class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.11.2"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.2/s3ctl-darwin-arm64.tar.gz"
      sha256 "73a0414201a32cdef2214398dea46d2305347bf4bc8d59afaafcf4792f46f6f0"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.2/s3ctl-darwin-amd64.tar.gz"
      sha256 "7d79fd8d9f5403c1fca43341646250e5228983ceee21541483b1830dd81d767b"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.2/s3ctl-linux-arm64.tar.gz"
      sha256 "49eb9b03838c0308871c52062d50a47fc381fc107b66ec2c3e9fccb6fa361873"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.2/s3ctl-linux-armv7.tar.gz"
      sha256 "764283712abc507f8b9c8392c065b13175a408ed8f6f87ca8937906827c25dc2"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.2/s3ctl-linux-amd64.tar.gz"
      sha256 "89fcd74df1f905c14663c212675cb0c508e3d66399a6bb7aeac0479cf9b2a1a4"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
