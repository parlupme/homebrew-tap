class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.8.2/parlup-darwin-arm64"
      sha256 "977963190494c9c276e1255cfa5bf8c9b0fa100738ec86ee7c15d941cdf69c41"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.8.2/parlup-darwin-amd64"
      sha256 "67089afd54363b8a230fc382be956697cbc95ee440236a21d5cd0e52e5e52a58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.8.2/parlup-linux-arm64"
      sha256 "18ac2f32d67481795e25d8c50f81cd7300c1aaa5b365d5b85c5eb5018d27fe00"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.8.2/parlup-linux-amd64"
      sha256 "1e46795002c824c679edd9b9c362d21404d42bbc06c32b6cd4a05de0a8eb6035"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
