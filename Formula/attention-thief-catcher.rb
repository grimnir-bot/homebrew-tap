class AttentionThiefCatcher < Formula
  desc "Diagnoses macOS focus-stealing bugs by logging window focus changes"
  homepage "https://github.com/Magnus-Gille/attention-thief-catcher"
  url "https://github.com/Magnus-Gille/attention-thief-catcher/archive/refs/heads/main.tar.gz"
  version "0.1.0"
  license "MIT"

  depends_on :macos
  depends_on :xcode => ["14.0", :build]

  def install
    system "swiftc", "-O",
           "-o", "attention-thief-catcher",
           "Sources/attention-thief-catcher.swift",
           "-framework", "AppKit"
    bin.install "attention-thief-catcher"

    # Install the LaunchAgent plist (user can load it manually)
    prefix.install "LaunchAgents/com.magnusgille.attention-thief-catcher.plist"

    # Install the analysis script (requires python3)
    libexec.install "Scripts/analyze.py"

    (bin/"attention-thief-analyze").write <<~SCRIPT
      #!/bin/bash
      exec python3 "#{libexec}/analyze.py" "$@"
    SCRIPT
  end

  def caveats
    <<~EOS
      To run attention-thief-catcher as a background daemon, load the LaunchAgent:

        # Edit the plist to point to the Homebrew binary:
        sed 's|~/.local/bin/attention-thief-catcher|#{opt_bin}/attention-thief-catcher|g' \\
          #{opt_prefix}/com.magnusgille.attention-thief-catcher.plist \\
          > ~/Library/LaunchAgents/com.magnusgille.attention-thief-catcher.plist

        launchctl load ~/Library/LaunchAgents/com.magnusgille.attention-thief-catcher.plist

      Accessibility permission is required. Grant it in:
        System Settings → Privacy & Security → Accessibility

      Logs appear in ~/Library/Logs/attention-thief-catcher/
    EOS
  end

  test do
    # The binary requires Accessibility permissions and a GUI session to
    # actually monitor focus, so we verify it compiled and is executable
    assert_predicate bin/"attention-thief-catcher", :executable?
    assert_predicate libexec/"analyze.py", :exist?
  end
end
