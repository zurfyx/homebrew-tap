class Minitart < Formula
  desc "GitHub Actions runners on your own Mac, every job in a fresh Tart VM"
  homepage "https://minitart.dev"
  url "https://github.com/zurfyx/minitart/releases/download/v0.1.53/minitart-0.1.53.tar.gz"
  version "0.1.53"
  sha256 "e229a2675df017027c24c258b243f09e93184e3435d6b379952781a843cb1e57"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "node"

  def install
    libexec.install "src", "dashboard", "images", "firewall", "package.json", "VERSION"
    (bin/"minitart").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/src/main.ts" "$@"
    SH
    pkgshare.install "README.md", "LICENSE", "docs"
  end

  def caveats
    <<~EOS
      Start it:
        minitart start

      The first time, it lists what it changes on this Mac, and asks first. Then
      it starts the service for you, and opens the dashboard: you do not need the
      `brew services start` that Homebrew names below.
      More: #{opt_pkgshare}/docs/setup.md

      To upgrade, run `minitart upgrade`: it waits for running jobs, and upgrades
      Tart and Softnet with it. After a plain `brew upgrade`, minitart restarts
      by itself once its running jobs end. Do not run `brew services restart`
      while jobs run: it does not wait for them.
    EOS
  end

  service do
    run [opt_bin/"minitart", "start"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/minitart.log"
    error_log_path var/"log/minitart.log"
  end

  test do
    assert_equal "minitart #{version}", shell_output("#{bin}/minitart --version").strip
    assert_match "minitart upgrade", shell_output("#{bin}/minitart --help")
    assert_path_exists libexec/"firewall/install.sh"
    refute_path_exists testpath/".minitart"
  end
end
