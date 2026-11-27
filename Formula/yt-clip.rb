class YtClip < Formula
  desc "Cut a clip out of a YouTube video by start and end time"
  homepage "https://github.com/singh-lokendra/yt-clip"
  url "https://github.com/singh-lokendra/yt-clip/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "db8952427df339b9e0ac783d0a6855290c3e4968f84831b87c423db32430fc0f"
  license :cannot_represent
  head "https://github.com/singh-lokendra/yt-clip.git", branch: "master"

  depends_on "deno"
  depends_on "ffmpeg"
  depends_on "yt-dlp"

  def install
    bin.install "bin/yt-clip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yt-clip --version")
    assert_match "End must be after start", shell_output("#{bin}/yt-clip x 1:00 0:30 2>&1", 1)
  end
end
