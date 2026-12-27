class Testwash < Formula
  desc "Fast, zero-LLM, cross-language test-weakening CI gate using tree-sitter"
  homepage "https://echolonius.github.io/testwash/"
  version "0.16.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Echolonius/testwash/releases/download/v0.16.2/testwash-macos-arm64.tar.gz"
      sha256 "8c65a6025840675cff5d4023e23d9068d2f0d22b272cfb96813152d598d29b59"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Echolonius/testwash/releases/download/v0.16.2/testwash-linux-x86_64.tar.gz"
      sha256 "799492cb4f559ab2a2f8dc756a0dc379ea2aa566d2aba82c96b6d6367b32a81a"
    end
    on_arm do
      url "https://github.com/Echolonius/testwash/releases/download/v0.16.2/testwash-linux-aarch64.tar.gz"
      sha256 "f0c6517c6459b42a9c3d2cf3de5e584374ed79521590d271c4d4af54835573f9"
    end
  end

  def install
    bin.install "testwash"
  end

  test do
    assert_match "testwash", shell_output("#{bin}/testwash --demo 2>&1", 1)
  end
end
