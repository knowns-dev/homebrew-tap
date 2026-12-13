class Knowns < Formula
  desc "The memory layer for AI-native software development"
  homepage "https://knowns.sh"
  version "0.37.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.4/knowns-darwin-arm64.tar.gz"
      sha256 "ea938d06b86e902223a5ee132a94661cf82ebcbb630f7b89d12785d698f5d694"
    end
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.4/knowns-darwin-x64.tar.gz"
      sha256 "7cb01dc601fd1862dd45fa9e07f69aadf455f99566ddc16e10fdc1497bfa173f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/knowns-dev/knowns/releases/download/v0.37.4/knowns-linux-x64.tar.gz"
      sha256 "827a150d9ff6e08c7c93dbf72abfbc6ba51e969eb8175c872d0ab25d5777dc37"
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
