class K9r < Formula
  desc "Operational Kubernetes harness for fleets of clusters"
  homepage "https://github.com/Fraser-Isbester/homebrew-tap"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/k9r-v0.1.2/k9r_Darwin_arm64.tar.gz"
      sha256 "77a7c5732119381b5af10c94207bd06da7dd3e6cd6441cccf0d45fb8054e9100"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/k9r-v0.1.2/k9r_Darwin_amd64.tar.gz"
      sha256 "9402c389f3134a1a6394b6abf4a943375a4a9c65bdd268651486af49b0c4c350"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/k9r-v0.1.2/k9r_Linux_arm64.tar.gz"
      sha256 "7937ba0f45c762a1e690f0bc745b99ff10228e6fff76f152436ea8a59d4b5ebb"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/k9r-v0.1.2/k9r_Linux_amd64.tar.gz"
      sha256 "03b01b3504c449ac97ede9a18d067ddf014c30651526b14d4c4dd0c6f2499331"
    end
  end

  def install
    bin.install "k9r"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/k9r version -s")
  end
end
