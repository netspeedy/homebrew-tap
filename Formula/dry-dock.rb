class DryDock < Formula
  desc "Prunes unused Docker images, build cache and volumes on a schedule"
  homepage "https://github.com/netspeedy/dry-dock"
  url "https://github.com/netspeedy/dry-dock/releases/download/v0.2.0/dry-dock-0.2.0.tar.gz"
  sha256 "6b95d4dae71165e7a7295de11c8eac84b21a7998b0d155d2756c9acea0f17d18"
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
      Settings go in ~/.config/dry-dock/config, which the first run
      creates with every setting commented out at its default.
    EOS
  end

  service do
    run [opt_bin/"dry-dock"]
    run_type :cron
    cron "0 * * * *"
    run_at_load true
    process_type :background
    environment_variables DRY_DOCK_LOG: var/"log/dry-dock.log"
    log_path var/"log/dry-dock.log"
    error_log_path var/"log/dry-dock.log"
  end

  test do
    assert_match "dry-dock #{version}", shell_output("#{bin}/dry-dock --version")
  end
end
