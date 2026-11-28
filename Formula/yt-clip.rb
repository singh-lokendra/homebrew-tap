class YtClip < Formula
  desc "Cut a clip out of a YouTube video or local file by start and end time"
  homepage "https://github.com/singh-lokendra/yt-clip"
  url "https://github.com/singh-lokendra/yt-clip/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "e1d3580f38201576613a00b3c974a55ae34e120e0056cc6cb489ac418cdf0ed9"
  license "GPL-3.0-only"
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

    system Formula["ffmpeg"].bin/"ffmpeg", "-loglevel", "error", "-f", "lavfi",
           "-i", "testsrc=size=160x120:rate=25", "-t", "10", "in.mp4"
    system bin/"yt-clip", "in.mp4", "0:02", "0:06", "out"
    duration = shell_output("#{Formula["ffmpeg"].bin}/ffprobe -v error -show_entries format=duration " \
                            "-of default=nw=1:nk=1 out.mp4").to_f
    assert_in_delta 4.0, duration, 0.5
  end
end
