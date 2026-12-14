class Knowns < Formula
  desc "The memory layer for AI-native software development"
  homepage "https://knowns.sh"
  version "0.37.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.7/knowns-darwin-arm64.tar.gz"
      sha256 "6da0c7c25b6f2ea200c2ab933d86f8f086cd2f1726fa1b24dcdd951ad805231c"
    end
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.7/knowns-darwin-x64.tar.gz"
      sha256 "3d614552f50349b37680110caa9d0e03ef1af6600fd6235170fbbd3571db5072"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.7/knowns-linux-x64.tar.gz"
      sha256 "16fd944bffc67b740249dc29fc357758c0943262ba8ffcf65d60674ad1503a29"
    end
  end

  def install
    # The archive's  is the engine and  the launcher (layout.json);
    # installed, the launcher is  and the engine sits beside it as knowns-engine.
    bin.install "knowns" => "knowns-engine"
    bin.install "knowns.launcher" => "knowns"
    bin.install_symlink "knowns" => "kn"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/knowns --version")
  end
end
