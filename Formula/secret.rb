class Secret < Formula
  desc "Sops dotenv vault encrypted to a Secure Enclave key, with a Touch ID cache"
  homepage "https://github.com/singh-lokendra/secret"
  url "https://github.com/singh-lokendra/secret/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d43bc0419e486b682c335fc9aaf1a40e1d3752dcb3173eab288c5458303d8e8e"
  license "GPL-3.0-only"
  head "https://github.com/singh-lokendra/secret.git", branch: "master"

  depends_on "age"
  depends_on "age-plugin-se"
  depends_on :macos
  depends_on "sops"

  uses_from_macos "python"

  def install
    bin.install "bin/secret"
    libexec.install "libexec/secret-agent"
    pkgshare.install "test/smoke.sh"
  end

  def caveats
    <<~EOS
      secret reads ~/.secrets/.env.encrypted with the age identity in
        ~/Library/Application Support/sops/age/keys.txt
      Create a Secure Enclave identity with:
        age-plugin-se keygen --access-control=any-biometry -o "$HOME/Library/Application Support/sops/age/keys.txt"
      See #{homepage} for creating the vault.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secret version")
    system pkgshare/"smoke.sh", bin/"secret"
  end
end
