class Knowns < Formula
  desc "The memory layer for AI-native software development"
  homepage "https://knowns.sh"
  version "0.37.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.6/knowns-darwin-arm64.tar.gz"
      sha256 "9f4996749ae5b4a47ec03894dac2665fad7fd96635567c8de02bda0c3f38c3ea"
    end
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.6/knowns-darwin-x64.tar.gz"
      sha256 "67637b31382db46365c5a0baabf0fbbff76201e9693b79b8107f8e2a8ee53bf0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.6/knowns-linux-x64.tar.gz"
      sha256 "6476e75a48112cb43d460a873245dc302e67951be5f31e038419dcd0becbf421"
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
