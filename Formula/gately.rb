# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.4/gately_v0.8.4_darwin_arm64.tar.gz"
      sha256 "dde00b2ba70fa8b49119a023c8abf3e40995cd4dceb543322b37017d644a9b73"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.4/gately_v0.8.4_darwin_amd64.tar.gz"
      sha256 "43a03ee1c5bc22a0d68e7d01b80fd11e26ee9323aa5378884e2fa04484fff980"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.4/gately_v0.8.4_linux_arm64.tar.gz"
      sha256 "b157fba69ad0eaa06b74696875a263ac0c6615ca917c4620b46f9b8f959ec27c"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.4/gately_v0.8.4_linux_amd64.tar.gz"
      sha256 "48a45e2c35f9f892835cf754508cf4f17e20821a9aec81b143678fa3dd14a82e"
    end
  end

  def install
    bin.install "gately"
  end

  service do
    run [opt_bin/"gately", "-c", var/"gately"]
    keep_alive true
    log_path var/"log/gately.log"
    error_log_path var/"log/gately.log"
  end

  def caveats
    # 配置目录由 Gately 首次启动时创建；brew 会在下面另外提示 brew services 的启动方式
    s = <<~EOS
      Admin UI: http://localhost:16680  (user admin, password gately.cn; change it after signing in)
      Config directory: #{var}/gately
      Log: #{var}/log/gately.log

      Upgrade with brew upgrade gately, then brew services restart gately.
    EOS
    on_linux do
      s += <<~EOS

        The service runs as your user, so listening on ports below 1024 (80/443) needs
          sudo setcap cap_net_bind_service=+ep "$(readlink -f #{opt_bin}/gately)"
        again after each upgrade.
      EOS
    end
    s
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gately -version")
  end
end
