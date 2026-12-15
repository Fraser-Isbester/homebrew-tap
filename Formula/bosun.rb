class Bosun < Formula
  desc "Operational Kubernetes harness for fleets of clusters"
  homepage "https://github.com/Fraser-Isbester/homebrew-tap"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.2.0/bosun_Darwin_arm64.tar.gz"
      sha256 "fe528d040c214f1db9d20c8ffed5cde277255f5b55c79faa21f7d0f0a03a6a8e"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.2.0/bosun_Darwin_amd64.tar.gz"
      sha256 "af71f97dce831d01bd54e45c416a4fcebf70916d0869fa866bc8868589e7414e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.2.0/bosun_Linux_arm64.tar.gz"
      sha256 "c22039ef10a04073e91eb7ed48884630da6741c9aa308be9b2c72939fbd0705f"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.2.0/bosun_Linux_amd64.tar.gz"
      sha256 "035ac6bcea46673ccb79a4ce87eac25edbf08287e9f2027d603c28c4a6806e04"
    end
  end

  def install
    bin.install "bosun"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bosun version -s")
  end
end
