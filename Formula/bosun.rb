class Bosun < Formula
  desc "Operational Kubernetes harness for fleets of clusters"
  homepage "https://github.com/Fraser-Isbester/homebrew-tap"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.4.0/bosun_Darwin_arm64.tar.gz"
      sha256 "6a8512f616cebbaa69d5c970e037c9f4bf97669a1a8ff9b7f7a123a77dc6d928"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.4.0/bosun_Darwin_amd64.tar.gz"
      sha256 "5bab2c94d2acd34fa84b9fe18805bb3e2b6e112d3cf6f969157c6859924e6536"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.4.0/bosun_Linux_arm64.tar.gz"
      sha256 "15fc41fdea23271798bf8a6193a1c304427610885155f4c9f4273f22cc6de88b"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/bosun-v0.4.0/bosun_Linux_amd64.tar.gz"
      sha256 "b55899146b3e72b2ca8a1953e3ea920c47b4f2d7cc68289332a7a65835ca7b8e"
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
