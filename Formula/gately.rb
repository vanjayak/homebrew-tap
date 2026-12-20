# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.9/gately_v0.7.9_darwin_arm64.tar.gz"
      sha256 "62b9e46aa1807fe7ba4dd20ed0411c9464dd6430a3f2cdb856ec7ff00fab47cf"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.9/gately_v0.7.9_darwin_amd64.tar.gz"
      sha256 "659df80384f245a8dcf30ebb55fef48574db9a1e1d0a5f1f636a88df426c8e6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.9/gately_v0.7.9_linux_arm64.tar.gz"
      sha256 "77a9174e6b3dbdfe37ff22dadda35996d1a3d33172983f147ec0832d47aedf64"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.9/gately_v0.7.9_linux_amd64.tar.gz"
      sha256 "70ac300cd759eed47bfbd5589cecdaaa09f189225d8f3648a7b49e3ce06b3d99"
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
