class Bosun < Formula
  desc "Operational Kubernetes harness for fleets of clusters"
  homepage "https://github.com/Fraser-Isbester/homebrew-tap"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.3.0/bosun_Darwin_arm64.tar.gz"
      sha256 "b25ddf41e9bfaac2b402f1b4dcfa0fc71a4ba514b645d6c05e9f071868d39493"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.3.0/bosun_Darwin_amd64.tar.gz"
      sha256 "81c0b118b6dbfdd1c2e6b4256f1ae53864b4087e8922396af219e967f820eff6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.3.0/bosun_Linux_arm64.tar.gz"
      sha256 "10b89c89791a18a49d4e63ce9bfc2a3fc77f2e17f5210693fab7d573c764a2ba"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.3.0/bosun_Linux_amd64.tar.gz"
      sha256 "a4bd24958ab0328ae8745e9cfa4a7bba0374449fb7aeb2e9513719cab63220eb"
    end
  end

  def install
    bin.install "bosun"
    bin.install_symlink "bosun" => "bo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bosun version -s")
    assert_match version.to_s, shell_output("#{bin}/bo version -s")
  end
end
