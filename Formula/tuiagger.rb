class Tuiagger < Formula
  desc "Terminal UI for viewing and interacting with OpenAPI/Swagger documentation"
  homepage "https://github.com/valVK/tuiagger"
  version "2.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.0/tuiagger_darwin_arm64.tar.gz"
      sha256 "cffc160798be7a57c1b423e31ac0d46c6cb1cbe96c98f9f9bbb13a024c1a7029"
    end
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.0/tuiagger_darwin_amd64.tar.gz"
      sha256 "496a6780ef3d20a9fccd60a40362722c9997f85fcaeca62a3405c01dd69b16f9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.0/tuiagger_linux_amd64.tar.gz"
      sha256 "cc106032bdaddebf53e6e63d404e18c2f6aed287147d603fa29150e58763666e"
    end
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.0/tuiagger_linux_arm64.tar.gz"
      sha256 "a08fa55797bed0cc88b3ff78477a64b421b4f68c28fa29d5e13935cf5b2a9c88"
    end
  end

  def install
    bin.install "tuiagger"
  end

  test do
    assert_match "tuiagger", shell_output("#{bin}/tuiagger --version")
  end
end
