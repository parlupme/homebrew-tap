class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.1/parlup-darwin-arm64"
      sha256 "ed0b29a94c5d060f4da8108f7886f2a7d396367bca409b540672440882dfb3fb"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.1/parlup-darwin-amd64"
      sha256 "87f06ac96d0d227a1dde253e68f651619474c759ba70ed8d40779b500b12509a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.9.1/parlup-linux-arm64"
      sha256 "cf8b1565c1614d2a1764dc390690908810631590f563c091b627675a5d094fc6"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.9.1/parlup-linux-amd64"
      sha256 "9b1308e207a0826dc0597b105f28755024e2b0add3e0e660de2d925ffbf6fca4"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
