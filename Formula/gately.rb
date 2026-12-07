# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.5/gately_v0.7.5_darwin_arm64.tar.gz"
      sha256 "ca652ae0d1dd244146433159225c13f205a894c7a840d12e5ee0882cd0427c42"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.5/gately_v0.7.5_darwin_amd64.tar.gz"
      sha256 "fd2898cbf9fc38ce9725f4af0824111d70c6915a7de277e7557bf5fa2c514a39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.5/gately_v0.7.5_linux_arm64.tar.gz"
      sha256 "97a5cf4a9db2fa990a0b4bd9b27d45b33738267985cbfa140cee9e7500772539"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.5/gately_v0.7.5_linux_amd64.tar.gz"
      sha256 "a6d00e7125bb26b1b75e546697ec5810d66b20391b25ef388e25fbd6408b8ada"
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
