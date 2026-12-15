class Tuiagger < Formula
  desc "Terminal UI for viewing and interacting with OpenAPI/Swagger documentation"
  homepage "https://github.com/valVK/tuiagger"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.2.0/tuiagger_darwin_arm64.tar.gz"
      sha256 "da6217a5c7631224663d2183b9d02ce1e78c01d84baddb6fe39e874ce42d600c"
    end
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.2.0/tuiagger_darwin_amd64.tar.gz"
      sha256 "4f374df59efa4e1e94675b3872e4bd906752a868b52ffa7e3a320557683452d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.2.0/tuiagger_linux_amd64.tar.gz"
      sha256 "e8cb8543028663a77b9bda794aeff101defee8ef22c1771caff1f05c77c75358"
    end
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.2.0/tuiagger_linux_arm64.tar.gz"
      sha256 "7d2948fd8ed4854e2336232752ac9cf1bf28ac616e6b00319903ad50022ea8b5"
    end
  end

  def install
    bin.install "tuiagger"
  end

  test do
    assert_match "tuiagger", shell_output("#{bin}/tuiagger --version")
  end
end
