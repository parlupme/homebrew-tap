class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.6.0/parlup-darwin-arm64"
      sha256 "62d2fc4053213fb387471938ad31dbb8cc3a60615c873f615cc9d9985bbd2fda"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.6.0/parlup-darwin-amd64"
      sha256 "e282e7190ba99800a76a78bf315ed652251840b4672fff36f27dffab8708fab2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.6.0/parlup-linux-arm64"
      sha256 "ba29909601e1bc1ecc1f83bfc3683b2c70ae0a4e1389f91b2ba81542a5b2b09d"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.6.0/parlup-linux-amd64"
      sha256 "ebeffb854729b93fa3b3d2df8553068d81d451d80517b153082bee6ce68b10e6"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
