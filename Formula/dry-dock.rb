class DryDock < Formula
  desc "Prunes unused Docker images, build cache and volumes on a schedule"
  homepage "https://github.com/netspeedy/dry-dock"
  url "https://github.com/netspeedy/dry-dock/releases/download/v0.1.0/dry-dock-0.1.0.tar.gz"
  sha256 "b24b46db12121327945734d1b7ebe805b8b7a9f1c9c4eeb6105bd1399eb7cb3c"
  license "MIT"

  depends_on :macos

  def install
    bin.install "dry-dock"
  end

  def caveats
    <<~EOS
      Start the hourly check, which also runs at login and after sleep:
        brew services start dry-dock

      A prune removes every stopped container, unused network, image no
      container uses, unused volume (named ones too) and all build cache.
      Settings go in ~/.config/dry-dock/config.
    EOS
  end

  service do
    run [opt_bin/"dry-dock"]
    run_type :cron
    cron "0 * * * *"
    run_at_load true
    process_type :background
    log_path var/"log/dry-dock.log"
    error_log_path var/"log/dry-dock.log"
  end

  test do
    assert_match "dry-dock #{version}", shell_output("#{bin}/dry-dock --version")
  end
end
