class LoginItems < Formula
  desc "List, disable and enable macOS login items, LaunchAgents and LaunchDaemons"
  homepage "https://github.com/singh-lokendra/login-items"
  url "https://github.com/singh-lokendra/login-items/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "06cd8f3dfe074555af31bbffb36ba57d9fafe196173931968dd92860d8ad8334"
  license "GPL-3.0-only"
  head "https://github.com/singh-lokendra/login-items.git", branch: "main"

  depends_on :macos

  def install
    bin.install "bin/login-items"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/login-items --version")
    assert_match "Usage:", shell_output("#{bin}/login-items help")
    assert_match "unknown command", shell_output("#{bin}/login-items bogus 2>&1", 1)
  end
end
