class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.56"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.56/s3ctl-darwin-arm64.tar.gz"
      sha256 "a1b9f83fc1c9f47dacf7c98362f60a9f39f6aa1a2374b77630db5d5cb27e8f0b"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.56/s3ctl-darwin-amd64.tar.gz"
      sha256 "a10d5f50d332abe00cf8f5d70081ae77cdfb6463036a27288a1f4f4da32244e6"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.56/s3ctl-linux-arm64.tar.gz"
      sha256 "c0ccabcd1f59006d92383dadc6347dc81a3ba6a0571f427eefd3973a45c86686"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.56/s3ctl-linux-armv7.tar.gz"
      sha256 "0b2a6837c8c1a1a22ad015a426ba28e7e3225290da8c539c73b48cf18be0e6fc"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.56/s3ctl-linux-amd64.tar.gz"
      sha256 "96547c5d725c48f62946fcaa40f19b4bd7c4be9193ca057a6e688310f4bcfd77"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
