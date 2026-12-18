class Mvd < Formula
  desc "Small media server for your own movie and TV collection"
  homepage "https://potato.video"
  url "https://github.com/potato-video/mvd/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "a5812bb4bd6a98b7a62b7d1fae816421d35f50c7495612b55fd479277da1e9a1"
  license "MIT"
  head "https://github.com/potato-video/mvd.git", branch: "main"

  option "with-downloads", "Downloads through Transmission (mvd torrent, and on the Incoming page)"
  option "with-unpack", "Unpack .zip and .rar archives on import"
  option "with-remux", "Repackage MKVs as HLS for Safari, with ffmpeg (brew install ffmpeg)"
  option "with-all", "All of the above: make PRESET=full"

  depends_on "go" => :build

  def install
    # The release builds' features, the website and uploads, and any of the
    # rest that were asked for.
    tags = %w[webui files]
    %w[downloads unpack remux].each { |t| tags << t if build.with?(t) || build.with?("all") }
    system "go", "build", *std_go_args(ldflags: "-X main.version=v#{version}"),
           "-tags", tags.join(" "), "./cmd/mvd"
  end

  def caveats
    <<~EOS
      mvd reads ~/.config/mvd/config.toml. Make one, then set video_dir and
      your TMDB key in it:
        mkdir -p ~/.config/mvd
        mvd setup config > ~/.config/mvd/config.toml
    EOS
  end

  service do
    run [opt_bin/"mvd", "server"]
    keep_alive successful_exit: false
    log_path var/"log/mvd.log"
    error_log_path var/"log/mvd.log"
    process_type :background
  end

  test do
    assert_match "mvd v#{version}", shell_output("#{bin}/mvd version")
  end
end
