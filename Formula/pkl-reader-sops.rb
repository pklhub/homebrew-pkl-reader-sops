class PklReaderSops < Formula
  desc "Pkl external resource reader for SOPS-encrypted files"
  homepage "https://github.com/pklhub/pkl-reader-sops"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pklhub/pkl-reader-sops/releases/download/v0.1.0/pkl-reader-sops_Darwin_arm64.tar.gz"
      sha256 "ba19961a26cb7189059e0fd5d0140ada321b639bccf6757f67cfaac8eacea133"
    end
    on_intel do
      url "https://github.com/pklhub/pkl-reader-sops/releases/download/v0.1.0/pkl-reader-sops_Darwin_x86_64.tar.gz"
      sha256 "cb33ddbe6585d877aa883806738e74f5ddb81a1cf299443db8c3cf546e402471"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pklhub/pkl-reader-sops/releases/download/v0.1.0/pkl-reader-sops_Linux_arm64.tar.gz"
      sha256 "2219e17ae469f752130e9c8d229924be85f7a7daa5707e023b2e56239bdb3636"
    end
    on_intel do
      url "https://github.com/pklhub/pkl-reader-sops/releases/download/v0.1.0/pkl-reader-sops_Linux_x86_64.tar.gz"
      sha256 "95b6172631b620a502f214d53c221cd37e6a289378a09ea09b2fd141667dc452"
    end
  end

  depends_on "pkl"
  depends_on "sops"

  def install
    bin.install "pkl-reader-sops"
  end

  test do
    (testpath/"test.pkl").write 'value = read("sops:missing.yaml").text'
    output = shell_output("pkl eval test.pkl --external-resource-reader 'sops=#{bin}/pkl-reader-sops' 2>&1", 1)
    assert_match(/cannot decrypt "[^"]*missing\.yaml" with sops: exit status/, output)
  end
end
