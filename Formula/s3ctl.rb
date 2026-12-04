class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.52"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.52/s3ctl-darwin-arm64.tar.gz"
      sha256 "74defc832b0294eaa26155d74ee40d458a2ab031c75e5f51f76dfb19c928a0d9"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.52/s3ctl-darwin-amd64.tar.gz"
      sha256 "6f55b8ba2407a298caccb52eaa1050b273720016589024e805d4b73400784f5d"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.52/s3ctl-linux-arm64.tar.gz"
      sha256 "031512aae0f5a85c59b0d0ac5d092cefbda93c945f7758296b1cc88c24de9396"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.52/s3ctl-linux-armv7.tar.gz"
      sha256 "e8fa5be3325fd940d1d72fd99fa50e9e1a18b236446cff1e09041f969c5e19b3"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.52/s3ctl-linux-amd64.tar.gz"
      sha256 "c5d64ad58c2e18d6e922f7cd7c269f14af5d1cbbfb02a87a71b8c30aa138e6f5"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
