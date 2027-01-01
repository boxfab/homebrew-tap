class Boxfab < Formula
  desc "Bare-metal microVM sandboxes, snapshots, templates, secrets, usage, and MCP setup"
  homepage "https://boxfab.io"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-darwin-arm64.tar.gz"
      sha256 "b3ef422344d159acc732c856a14310214144d75d7676bb05dd96ed1bed6bcfaa"
    end

    on_intel do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-darwin-x86_64.tar.gz"
      sha256 "63f44565413005070291e16650362852ed2050557e011651c3dc91d8ccf04b0e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/boxfab/cli/releases/download/v#{version}/boxfab-linux-x86_64.tar.gz"
      sha256 "bcc630e90666c75c92c525286a1ffd9cfb99af5335c45aab8ca73e93c0f73371"
    end
  end

  def install
    bin.install "boxfab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boxfab --version")
  end
end
