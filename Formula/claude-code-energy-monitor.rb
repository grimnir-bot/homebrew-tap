class ClaudeCodeEnergyMonitor < Formula
  desc "Real-time token usage and energy estimates for Claude Code sessions"
  homepage "https://github.com/Magnus-Gille/claude-code-energy-monitor"
  url "https://github.com/Magnus-Gille/claude-code-energy-monitor/archive/refs/heads/master.tar.gz"
  version "0.1.0"
  license "MIT"

  depends_on "python@3"

  def install
    # Install the main statusline script
    libexec.install "statusline.py"
    libexec.install "energy_constants.py"

    # Create a wrapper that invokes Python with the correct path
    (bin/"claude-energy-monitor").write <<~SCRIPT
      #!/bin/bash
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/statusline.py" "$@"
    SCRIPT

    # Install analysis utilities
    libexec.install "analyze_tokens.py"
    libexec.install "sum_jsonl.py"
    libexec.install "plot_daily.py"

    (bin/"claude-energy-analyze").write <<~SCRIPT
      #!/bin/bash
      exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/analyze_tokens.py" "$@"
    SCRIPT
  end

  def caveats
    <<~EOS
      Usage as a Claude Code statusline:
        claude config set statusLine "$(claude-energy-monitor)"

      Or run directly:
        claude-energy-monitor

      Token analysis:
        claude-energy-analyze
    EOS
  end

  test do
    # Verify installed Python scripts are syntactically valid
    system Formula["python@3"].opt_bin/"python3", "-c",
           "import py_compile; py_compile.compile('#{libexec}/statusline.py', doraise=True)"
    system Formula["python@3"].opt_bin/"python3", "-c",
           "import py_compile; py_compile.compile('#{libexec}/energy_constants.py', doraise=True)"
    # Verify the wrapper script exists and is executable
    assert_predicate bin/"claude-energy-monitor", :executable?
  end
end
