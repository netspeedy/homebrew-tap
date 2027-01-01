class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.11.3"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.3/s3ctl-darwin-arm64.tar.gz"
      sha256 "61ea1370c949e48f2ae8e988af305ee9dd24629e0b67751cab909c66cb68e2ea"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.3/s3ctl-darwin-amd64.tar.gz"
      sha256 "f648724091609194e0811e473fb32c32622eec00d2cede147031eb41558ef25d"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.3/s3ctl-linux-arm64.tar.gz"
      sha256 "52398b3cfcc4617429f6233c6731db0c27898548b557abf84deaacda14323b2b"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.3/s3ctl-linux-armv7.tar.gz"
      sha256 "825b8bb4b9de7fb5f1a15df6065ede0164cdb68732213e9cc5ee31a4198dbbf3"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.11.3/s3ctl-linux-amd64.tar.gz"
      sha256 "c7e2fb378f0045307ab2290bfb19cb906888ff7739faf8a50bb0e36e9e8c835e"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
