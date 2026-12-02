class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.50"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.50/s3ctl-darwin-arm64.tar.gz"
      sha256 "0c67218715d5c6e73dd4b3c6f7240b4768b0f8641f03a448c6af5b492daf6c3f"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.50/s3ctl-darwin-amd64.tar.gz"
      sha256 "887a02c2060aeb68541af87bfea98ac96cb462e6cf011d42766a0a250d4bf86f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.50/s3ctl-linux-arm64.tar.gz"
      sha256 "0310efc8b1168dd81356a0c867a1884c3cb51d20e52a2096cfdbe23fec4e25a3"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.50/s3ctl-linux-armv7.tar.gz"
      sha256 "14f04354fc9748d9e9e989130911fb4814c8bbc37c0cd4c301c23779b006bd6e"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.50/s3ctl-linux-amd64.tar.gz"
      sha256 "e6dc19c651fea10c498b558daad3f197eff9f02f50824ade3437b28963900b88"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
