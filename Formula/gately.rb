# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.2/gately_v0.8.2_darwin_arm64.tar.gz"
      sha256 "03d16f7d4ef5ae84c0c5a14c06b10d90feb5170dbd1c5e67d32108995a3aa65f"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.2/gately_v0.8.2_darwin_amd64.tar.gz"
      sha256 "eda5dfcf0038cb618537120979e09d7a2763818f3d96ed64dc5da64f777ea13f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.2/gately_v0.8.2_linux_arm64.tar.gz"
      sha256 "40065e537584285dc9b9864de0139d148d6ccccd14f68bc1ca382177417847a5"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.2/gately_v0.8.2_linux_amd64.tar.gz"
      sha256 "eeb28b395974bb0ee7755893468e9938aacc88540a54383fa10d420cbca2e094"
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
