# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.3/gately_v0.8.3_darwin_arm64.tar.gz"
      sha256 "b2ace93eca8bbf7ec19bf9684ea746603b96d59e84f3317675eb12079d55ea8b"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.3/gately_v0.8.3_darwin_amd64.tar.gz"
      sha256 "4fe74bd3c4960a45610aa281010a43063b8d6546b32e7c6b0630a38b1bc59509"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.3/gately_v0.8.3_linux_arm64.tar.gz"
      sha256 "e1f1c49856c8d8f4f1e9fd3b1ead49ba58f92784a88fa943274218087c079b1b"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.3/gately_v0.8.3_linux_amd64.tar.gz"
      sha256 "c6a1b52a9039a254508789e85ad64faba25d6aea93075b14fc315ac6591fd985"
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
