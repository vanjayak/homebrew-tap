# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  version "0.7.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.4/gately_v0.7.4_darwin_arm64.tar.gz"
      sha256 "43bec2fb9f074e3703fd559149bd2635d07816c2e341dd8db7d6cc3131f714ad"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.4/gately_v0.7.4_darwin_amd64.tar.gz"
      sha256 "2220ba45cbaf2674c014657f6da5928e44f1ddf0b751355c720e6fb908be2160"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.4/gately_v0.7.4_linux_arm64.tar.gz"
      sha256 "9601fca3a834f0f290141009bb8595ffb371029439c4d2a39b0775c0cd99c643"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.4/gately_v0.7.4_linux_amd64.tar.gz"
      sha256 "611f91cb942bce274a850ddfdd2b274f73e396415ca0fcc2803c6b4a1fbf6bea"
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
