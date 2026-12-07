class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.5.0/parlup-darwin-arm64"
      sha256 "19a86f4894c9e2289217fe52679fa6520ba5590d1f9826987fd2831bd946f28e"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.5.0/parlup-darwin-amd64"
      sha256 "18247f4040841f2e9d4b46f4a72b4e2c4bda71c8b70a0f23df5a044cbafdac70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.5.0/parlup-linux-arm64"
      sha256 "5e3ee69f30bfefc6a85594c88f9247e88891cb2b22e35132e23ab95cd1bfa419"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.5.0/parlup-linux-amd64"
      sha256 "7bfb7fc609d14da4d9251b25d6f36d1b749a44c567430155621e5d9cbc1e387a"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
