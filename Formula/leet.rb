class Leet < Formula
  desc "LeetCode in your terminal, over SSH"
  homepage "https://github.com/rohitnikamm/leet-ssh"
  url "https://github.com/rohitnikamm/leet-ssh/archive/refs/tags/v0.4.5.tar.gz"
  sha256 "9398b2eda83b426d701fc4f81b3076a05d02b41855ca4de4d25b9d81dff0730f"
  head "https://github.com/rohitnikamm/leet-ssh.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/leet"
  end

  service do
    run [opt_bin/"leet", "serve"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/leet.log"
    error_log_path var/"log/leet.log"
  end

  def caveats
    <<~EOS
      Start the SSH server (it starts again at login):
        brew services start leet

      Then add this to ~/.ssh/config and connect with `ssh leet`:
        Host leet
          HostName 127.0.0.1
          Port 23234
          RequestTTY yes

      Sign in once with `leet signin` (reads your LeetCode sign-in from Chrome;
      click Always Allow on the Keychain prompt). `leet` alone runs the TUI here.
    EOS
  end

  test do
    assert_match "leet serve", shell_output("#{bin}/leet --help")
  end
end
