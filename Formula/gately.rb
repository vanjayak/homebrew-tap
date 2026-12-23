# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.0/gately_v0.8.0_darwin_arm64.tar.gz"
      sha256 "71b61754d306653796921e7c1cb2fb0160a34ad45dedcf7a0a05e0221a3949f3"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.0/gately_v0.8.0_darwin_amd64.tar.gz"
      sha256 "a9413ea1393677c4187b8826d72ebe67aecb1a2ad1b1a2546dd24e481734ed91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.0/gately_v0.8.0_linux_arm64.tar.gz"
      sha256 "ee87c390732c881761a11ed8b98f404cf7cf887389d32f08bbcb8e690db2da71"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.8.0/gately_v0.8.0_linux_amd64.tar.gz"
      sha256 "cebaf3b7aaa1a621ac2a8ebcd92e89689b044d4a5129b11ab3ac357edada4683"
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
