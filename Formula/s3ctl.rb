class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.10.0"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.0/s3ctl-darwin-arm64.tar.gz"
      sha256 "7faef7b064deaa70294f747c2ab573bef2b1cce53d67cad1f3b30aea058b29fe"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.0/s3ctl-darwin-amd64.tar.gz"
      sha256 "a4ec733ab92512ae8a59b36612538b7e4d35b20c30ce1e3099b507adff56d702"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.0/s3ctl-linux-arm64.tar.gz"
      sha256 "6d337ad25f15741239c050499f18fbe218b049c85fa3d784caddc73bed5f6aa5"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.0/s3ctl-linux-armv7.tar.gz"
      sha256 "6486c7792cc7103c90056be922128e1bd3b3a837bd6667b65043347914aac8b1"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.10.0/s3ctl-linux-amd64.tar.gz"
      sha256 "360e0cfe087223d9444760969b4ea01afb8ad3c4ef88f6c80032babb0bc70712"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
