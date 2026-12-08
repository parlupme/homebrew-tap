class Parlup < Formula
  desc "Permanent <handle>.parlup.me addresses, shared sessions, Objects & Memory CLI"
  homepage "https://parlup.me"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.5.1/parlup-darwin-arm64"
      sha256 "a0a2050af46c54f9025758c30af29202443414d889d7507a16578de2969b2e11"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.5.1/parlup-darwin-amd64"
      sha256 "323dea76b848a8b22137c298eadfa609d54fe4dfe0470347c67eccea275ac8ea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/parlupme/releases/releases/download/v0.5.1/parlup-linux-arm64"
      sha256 "3add29c002c3b81935b6163917302bac233d414fc900d3a85cc943872dee7275"
    else
      url "https://github.com/parlupme/releases/releases/download/v0.5.1/parlup-linux-amd64"
      sha256 "dbe0ed0467520b191412a6b8b7dfbedd77247762214b5e7cc661466608f9be85"
    end
  end

  def install
    bin.install Dir["parlup-*"].first => "parlup"
  end

  test do
    assert_match "parlup", shell_output("#{bin}/parlup version")
  end
end
