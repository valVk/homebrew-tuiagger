class Tuiagger < Formula
  desc "Terminal UI for viewing and interacting with OpenAPI/Swagger documentation"
  homepage "https://github.com/valVK/tuiagger"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.4.0/tuiagger_darwin_arm64.tar.gz"
      sha256 "44040033215da5e122b4c18506ec6286926525c1c71420668a78ad54010b3cb4"
    end
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.4.0/tuiagger_darwin_amd64.tar.gz"
      sha256 "12b681832cffc253fd9e6df15fcb4bc216a74a16071cf9dff6293915257066e1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.4.0/tuiagger_linux_amd64.tar.gz"
      sha256 "11f9cb5e1c8f466f9a59796b4cc6d0256ce207b075d252caa580abad798a6753"
    end
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.4.0/tuiagger_linux_arm64.tar.gz"
      sha256 "aedb373a8f80422b3fa0bc2c55e89f9436843ca16d0527081b149121b8bd598c"
    end
  end

  def install
    bin.install "tuiagger"
  end

  test do
    assert_match "tuiagger", shell_output("#{bin}/tuiagger --version")
  end
end
