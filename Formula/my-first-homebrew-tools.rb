class MyFirstHomebrewTools < Formula
  desc "handmade original homebrew tools"
  homepage "https://github.com/mizunoryuki/my-first-homebrew-tools"
  url "https://github.com/mizunoryuki/my-first-homebrew-tools/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "de7bd9563412bb2f0ed67bca1710ef074fed0781e457f9e24baa85aa611b39d3"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_predicate bin/"my-first-homebrew-tools", :exist?

    begin
      IO.popen("#{bin}/my-first-homebrew-tools") do |io|
        sleep 2
        Process.kill("INT", io.pid)
        output = io.read
        assert_match "Press Ctrl+C to stop", output
      end
    rescue Errno::EINTR, Errno::EPIPE, Errno::ESRCH
      # プロセス終了時の例外を無視
    end
  end
end
