class Boxfab < Formula
  desc "Bare-metal microVM sandboxes, snapshots, templates, secrets, usage, and MCP setup"
  homepage "https://boxfab.io"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-darwin-arm64.tar.gz"
      sha256 "6236c6be3b4185f96b5dd63104eea7e6b366ef51338f4538ec207eb20623022e"
    end

    on_intel do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-darwin-x86_64.tar.gz"
      sha256 "9468e17f14609a631150eb78085d094d6c5e0357d9668d6a9a8259a47427054e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-linux-x86_64.tar.gz"
      sha256 "f61d0fd176300d8a8324da97800498b2ad435a8383d75a4128eca2f6093294dd"
    end
  end

  def install
    bin.install "boxfab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boxfab --version")
  end
end
