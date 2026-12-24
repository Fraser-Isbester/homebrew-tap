class Scry < Formula
  desc "Operational Kubernetes harness for fleets of clusters"
  homepage "https://github.com/Fraser-Isbester/homebrew-tap"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/scry-v0.6.0/scry_Darwin_arm64.tar.gz"
      sha256 "19da318b1b5dc48d28faa04510339ad44dc236f81717fa9bfdfeaf4c126fd4cd"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/scry-v0.6.0/scry_Darwin_amd64.tar.gz"
      sha256 "7686d127842eb7bd2178482a7f34f200a49039660df4d5c83246d8d06d8abbad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/scry-v0.6.0/scry_Linux_arm64.tar.gz"
      sha256 "4900561c45f852d3d9d1ba0d95024a1d275d4f6d7319290c2047046245eaf1b0"
    end
    on_intel do
      url "https://github.com/Fraser-Isbester/homebrew-tap/releases/download/scry-v0.6.0/scry_Linux_amd64.tar.gz"
      sha256 "741b6b809946a4678a22fe293304b24e685b9f0a2c6782eb5672ad4920438b45"
    end
  end

  def install
    bin.install "scry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scry version -s")
  end
end
