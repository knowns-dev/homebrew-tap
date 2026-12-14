class Knowns < Formula
  desc "The memory layer for AI-native software development"
  homepage "https://knowns.sh"
  version "0.37.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.8/knowns-darwin-arm64.tar.gz"
      sha256 "bd3f3edf4811ef078d4352dbb667bd668d87a084b3428ca2363666bb224499b2"
    end
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.8/knowns-darwin-x64.tar.gz"
      sha256 "ec259832d75c3e776e9328319f18a6a77f392d0250501c50db985d4fbadcb542"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.8/knowns-linux-x64.tar.gz"
      sha256 "e0695bdf147fb8045a3a34af7bbf42407d199826be5b5fc6e5a4b719ff34e7f3"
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
