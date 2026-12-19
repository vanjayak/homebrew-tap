# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.8/gately_v0.7.8_darwin_arm64.tar.gz"
      sha256 "f197d889859fef72f12739acf516c69ab16a9adfaf2654b9712aa9e436b07fc3"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.8/gately_v0.7.8_darwin_amd64.tar.gz"
      sha256 "0bf375b5cf9ad1262438ea167a8672de495be5da899e451543b77ed1065da0e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.8/gately_v0.7.8_linux_arm64.tar.gz"
      sha256 "e90b2f9d8541248c2c583b1c41ec93b160050d47fdfae1d5f6ef4354aa7bb54e"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.8/gately_v0.7.8_linux_amd64.tar.gz"
      sha256 "3b9f0c44d434b723944dfa8d635b26f7d7cdfdc58f3550452af9bd2e60944d1c"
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
