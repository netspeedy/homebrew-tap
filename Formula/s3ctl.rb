class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.10.1"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.1/s3ctl-darwin-arm64.tar.gz"
      sha256 "6aa3b05f13273a93ab2504366c6059734191d8b764d2190b2063663fff282166"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.1/s3ctl-darwin-amd64.tar.gz"
      sha256 "7ec057b5590c3f787bd839f020a0a672900b20a7cf1010572f9d0fc88bcdd2e0"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.1/s3ctl-linux-arm64.tar.gz"
      sha256 "0450bb35ec7203b8c9e388d6d5b0cd3bf91e9c92dd17893dc358f463657edd46"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.1/s3ctl-linux-armv7.tar.gz"
      sha256 "b657ba712abc93305e50645bb790ec040bc3fe05075dffebfb8ae98e51e0a568"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.1/s3ctl-linux-amd64.tar.gz"
      sha256 "8263da4e1c22d93ad4fbe8d79a2d62f8b5f6ae330f5e1f32b3f87208cf719e2d"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
