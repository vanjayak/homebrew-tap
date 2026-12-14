# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.7/gately_v0.7.7_darwin_arm64.tar.gz"
      sha256 "6ef72f630a72ecc33e71e33bd8bb71ab9e0becd913c38ea48172c12f8edfd0b8"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.7/gately_v0.7.7_darwin_amd64.tar.gz"
      sha256 "ae25ab16eeb7f69a65acbb02d492a9be89e155129005d7b6ef5c3fc6484c3ef4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.7/gately_v0.7.7_linux_arm64.tar.gz"
      sha256 "a2e28c6131fc5575189e74172350c1ccb3d0fab1112aabe56a71477599cc7dbf"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.7/gately_v0.7.7_linux_amd64.tar.gz"
      sha256 "94876bafe60432ad0719ea2d6d52342d14296d6ee5bd0cd66b4c1e7cd01b8724"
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
