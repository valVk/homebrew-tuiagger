class Tuiagger < Formula
  desc "Terminal UI for viewing and interacting with OpenAPI/Swagger documentation"
  homepage "https://github.com/valVK/tuiagger"
  version "2.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.3.0/tuiagger_darwin_arm64.tar.gz"
      sha256 "6298f7b0885c17f27da4ba4295d694f0ed106aed576490ebe778937ffababa7f"
    end
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.3.0/tuiagger_darwin_amd64.tar.gz"
      sha256 "a15b79109ca0ebce83acca61e593710e1b9a75918fb10fd2f64f4fb645d835a3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.3.0/tuiagger_linux_amd64.tar.gz"
      sha256 "dde81348b3b23b7b4ba1412360a56a79bd065a868ced703781fc1f625051c018"
    end
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.3.0/tuiagger_linux_arm64.tar.gz"
      sha256 "cec274b6e137bdb7eb715cd92c6501e9ca7f1f965fec507cda43403e1bfe3d70"
    end
  end

  def install
    bin.install "tuiagger"
  end

  test do
    assert_match "tuiagger", shell_output("#{bin}/tuiagger --version")
  end
end
