# 本文件由 Gately 发布流程（deploy/homebrew/formula.sh）自动生成，请勿手工修改
class Gately < Formula
  desc "Self-hosted gateway: reverse proxy, certificates, DDNS, port forwarding and more"
  homepage "https://gately.cn"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.6/gately_v0.7.6_darwin_arm64.tar.gz"
      sha256 "ca5ac51e6d75f648ee5724bc8c5ddeddad64360e0f9c4c9b6efa2a2acdb9c497"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.6/gately_v0.7.6_darwin_amd64.tar.gz"
      sha256 "29b06e6f1f82bd3366363ca2d4083387f615dc1b70a2f050ffcd048a3c3f00a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.6/gately_v0.7.6_linux_arm64.tar.gz"
      sha256 "2230d7832fe7e7c12ea5a763cccd0782276c256d653ff8bbd910c550956d418d"
    end
    on_intel do
      url "https://github.com/wangwanjie/gately/releases/download/v0.7.6/gately_v0.7.6_linux_amd64.tar.gz"
      sha256 "f6e43b5cf0a6ec0763edfe2397abec2cb931d20860cc2b78f85d08759b029457"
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
