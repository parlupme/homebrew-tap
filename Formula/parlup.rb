class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.5/parlup-darwin-arm64"
      sha256 "2b841a25b5399b551821cd146386ba96e9d4d9d46b8caccf77201e79c4c4075b"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.5/parlup-darwin-amd64"
      sha256 "c755445d790b1465b3aeb70315b557878a64929809354520147c72da25440e6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.5/parlup-linux-arm64"
      sha256 "8b95cdd2f5c9c805bf19fd25144f354d634b6c03928d6d4243dcfc3ba37c5de4"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.5/parlup-linux-amd64"
      sha256 "c630f4374c83a5cab3140daf743c9937a2ad56812fb1865bfdfcdbcc70f166e3"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
