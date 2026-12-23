class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.8/parlup-darwin-arm64"
      sha256 "6753a0c2734e825ba8fbb6e9156748a5c4f223af4fa7518cf0da1ab705507dbf"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.8/parlup-darwin-amd64"
      sha256 "fc0f5221b4ba86c0a6a5e14ccaf4ec4a9fd16e1ff2bde05f4273160e4dc142be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.8/parlup-linux-arm64"
      sha256 "6db8e079cc27b3318e2a2a6b44974365f6c6b0f28d84e86581035fa3c0b04a38"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.8/parlup-linux-amd64"
      sha256 "60721dda95d3ea3b24d2330c7a548b35918908273a84418c596079fbc8e7bbcd"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
