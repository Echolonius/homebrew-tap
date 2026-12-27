class Testwash < Formula
  desc "Fast, zero-LLM, cross-language test-weakening CI gate using tree-sitter"
  homepage "https://echolonius.github.io/testwash/"
  version "0.16.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Echolonius/testwash/releases/download/v0.16.3/testwash-macos-arm64.tar.gz"
      sha256 "656b19e38f9bb93f72683fc660fbf3843e3d6eab45905d4ec5e5215b73349f3f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Echolonius/testwash/releases/download/v0.16.3/testwash-linux-x86_64.tar.gz"
      sha256 "c58210df83ed10de17b6c57645c5b69d39f8a53590b6afe2c366dea64997fdfc"
    end
    on_arm do
      url "https://github.com/Echolonius/testwash/releases/download/v0.16.3/testwash-linux-aarch64.tar.gz"
      sha256 "74dd3a5cefb8e278084c13fd00f1fb12e1d977d66797350008ef4b4737fe1a27"
    end
  end

  def install
    bin.install "testwash"
  end

  test do
    assert_match "testwash", shell_output("#{bin}/testwash --demo 2>&1", 1)
  end
end
