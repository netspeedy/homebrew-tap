class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.57"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.57/s3ctl-darwin-arm64.tar.gz"
      sha256 "f03e3525e0643af1d4fde9b2624e5c2f7744458c916fefb4e877816445d06761"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.57/s3ctl-darwin-amd64.tar.gz"
      sha256 "6f437f8ab04629c5406c2bd3dffe894f79e5cf14c12c45cc61518068b63f0739"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.57/s3ctl-linux-arm64.tar.gz"
      sha256 "530e8823204833d307546677d837b7d3f36ffdab3cec7d87909bb92b006671cd"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.57/s3ctl-linux-armv7.tar.gz"
      sha256 "9b49945cfaa2e34a189bfb0ea802a03960d1242bbe6bfbed843f5a5a9b42aa2c"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.57/s3ctl-linux-amd64.tar.gz"
      sha256 "0ddce64fd8a8de4fcae62d0abfb72fdcd301d3177ccf3515b68d8b17fa4f675e"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
