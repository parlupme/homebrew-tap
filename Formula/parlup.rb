class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.2/parlup-darwin-arm64"
      sha256 "9423c34c8cf6b4af3cf4780a78a13a935bc119dbb7f052b459ef45eebe7a41d5"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.2/parlup-darwin-amd64"
      sha256 "4e35d78c339805a7a111b19a06edf300fd479e0429d43e2ee90bfb020ab9c22d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.2/parlup-linux-arm64"
      sha256 "461ca28456dcbcbe3d2e873f44d09f6438e127e405e5dfb531b5872138e5228f"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.2/parlup-linux-amd64"
      sha256 "e12c8f17c0dd94bade847047e703dad6c7df1764fd8f10263ba4ec2c832d80b9"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
