# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.1/gately_v0.8.1_darwin_arm64.tar.gz"
      sha256 "4ef09ed8b3c2649732a773914e5afcf124362b4a2090a5fa0b30d95e30e25219"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.1/gately_v0.8.1_darwin_amd64.tar.gz"
      sha256 "4604a04e751bba139ee3c134d26c4b4e7f760ab86a739b69145e773d59e5f663"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.1/gately_v0.8.1_linux_arm64.tar.gz"
      sha256 "75f9ed9ac685b25bcf37e64c7e7b3bc0d6fce8ac0b75b2aa06f1ae05f69248a2"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.1/gately_v0.8.1_linux_amd64.tar.gz"
      sha256 "974b59c832676bdf88a8e0fc0024e1751b7efb057b253ca226cae0249cfcf8bf"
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
