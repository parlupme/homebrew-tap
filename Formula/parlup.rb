class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.8.0/parlup-darwin-arm64"
      sha256 "8f977fe3d8cdd06ad4043dd0c2af301a6f50433d2f2d75d39c35294d88810034"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.8.0/parlup-darwin-amd64"
      sha256 "77d8410d0f0b746de71e73da5330ebc976c4c58c5b65d7fa4c74f9ab016fc11f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.8.0/parlup-linux-arm64"
      sha256 "1b41e9ba06740094a1f1e4ecbc33fc05530a9c73eeb2ee517601f46c63d92ce5"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.8.0/parlup-linux-amd64"
      sha256 "1c0406609a905962d74c00bd2ebc51dbb95e758628d9a2c5d4d11f4cb76dfec5"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
