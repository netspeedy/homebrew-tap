class S3ctl < Formula
  desc "S3-compatible bucket provisioning and scoped credential automation"
  homepage "https://github.com/netspeedy/s3ctl"
  version "0.8.59"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.59/s3ctl-darwin-arm64.tar.gz"
      sha256 "cd22becdfaa091008b7738351b5e578c5c9b819fabb4dfa11c646693fb928a42"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.59/s3ctl-darwin-amd64.tar.gz"
      sha256 "54cb1a570e89cb1a859923a823e23631bd5a65f17450f3cd7e383acf86c9f4fa"
    end
  elsif OS.linux?
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.59/s3ctl-linux-arm64.tar.gz"
      sha256 "abafc50762d2afe09e739e56f9b2428ebf96c0465aceca3aceabe3c922ad41cb"
    elsif Hardware::CPU.arm?
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.59/s3ctl-linux-armv7.tar.gz"
      sha256 "e9354739f55db5c5b7922de912548c9f8db5c0fd70cd966832e729b92f38d583"
    else
      url "https://github.com/netspeedy/s3ctl/releases/download/v0.8.59/s3ctl-linux-amd64.tar.gz"
      sha256 "57f5d03bade3f490e41ba0f09b35144f5df6a3b0fdd5bcaeaa597c28544dea55"
    end
  end

  def install
    bin.install Dir["s3ctl-*"][0] => "s3ctl"
  end

  test do
    assert_match "Version:", shell_output("#{bin}/s3ctl --version")
  end
end
