class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.8.1/parlup-darwin-arm64"
      sha256 "802f28f85de32da0f490a1abd05627e7bb3c7c7a4c11aadbce61888dbaca7b07"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.8.1/parlup-darwin-amd64"
      sha256 "8f76392e1edacd800b86ead68444c0f936df3f50de70542e6976b4f89983222f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.8.1/parlup-linux-arm64"
      sha256 "e6c6e5e0ffc15bbf51380384306cb72b9f57cb62f38d3bf753fcce9ffbaa45b1"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.8.1/parlup-linux-amd64"
      sha256 "c16c2ac7a4cee565e0d62e3f4b36d9b4bc4a7519e86c55f7540f103a70a455e7"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
