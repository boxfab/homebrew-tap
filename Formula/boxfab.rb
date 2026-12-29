class Boxfab < Formula
  desc "Bare-metal microVM sandboxes, snapshots, templates, secrets, usage, and MCP setup"
  homepage "https://boxfab.io"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-darwin-arm64.tar.gz"
      sha256 "fb0f752644bf794aee62be731de643701373b645a6f48fe7499ef582dd1a1172"
    end

    on_intel do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-darwin-x86_64.tar.gz"
      sha256 "df382bd27e2b5073efc62186c5500d0f1024597125e04835cbabac33c669a34f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-linux-x86_64.tar.gz"
      sha256 "a8c59fbbce309933d6043d305553eda21bb77ada710ce596c336834a9e61c95d"
    end
  end

  def install
    bin.install "boxfab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boxfab --version")
  end
end
