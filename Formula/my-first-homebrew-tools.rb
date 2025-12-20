class MyFirstHomebrewTools < Formula
  desc "handmade original homebrew tools"
  homepage "https://github.com/mizunoryuki/my-first-homebrew-tools"
  url "https://github.com/mizunoryuki/my-first-homebrew-tools/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "8d16088c436e547d5b2a3fa1d19115c4a093ec87d53f326c3a4fb812dfe130ab"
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
