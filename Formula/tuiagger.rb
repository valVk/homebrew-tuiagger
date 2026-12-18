class Tuiagger < Formula
  desc "Terminal UI for viewing and interacting with OpenAPI/Swagger documentation"
  homepage "https://github.com/valVK/tuiagger"
  version "2.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.1/tuiagger_darwin_arm64.tar.gz"
      sha256 "8507544d2e34d55b282282afa30de8acefc0fda3a7aea65bb32f06a931eb6be3"
    end
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.1/tuiagger_darwin_amd64.tar.gz"
      sha256 "3d13e4581cc71d91c291c61fcc16952ba7932537f37db17b0eea5a78c7489ffd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.1/tuiagger_linux_amd64.tar.gz"
      sha256 "338f6697918d0fda14540090989a8b56b443f00da7bc7eabed588698a8519f47"
    end
    on_arm do
      url "https://github.com/valVK/tuiagger/releases/download/v2.5.1/tuiagger_linux_arm64.tar.gz"
      sha256 "1ed9ac0e665fabe6316e4f7aedf8546379fcd0f9e3f513d0ce9d960cf1164e1f"
    end
  end

  def install
    bin.install "tuiagger"
  end

  test do
    assert_match "tuiagger", shell_output("#{bin}/tuiagger --version")
  end
end
