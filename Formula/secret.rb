class Secret < Formula
  desc "Read and write a sops dotenv vault encrypted to a Secure Enclave key, with a Touch ID cache"
  homepage "https://github.com/singh-lokendra/secret"
  url "https://github.com/singh-lokendra/secret/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f20f717ad70b1c7a9ee6b65deb9ba3f4f432db41f8be6e3667f73b18542196c6"
  license :cannot_represent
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
