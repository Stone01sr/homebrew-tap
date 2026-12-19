cask "agentcalendar" do
  version "0.1.0"
  sha256 "8d22ab6c72e3dd60f34ef62fb8124cb44cf4ad41b048088c263f689296aa77c7"

  url "https://github.com/Stone01sr/AgentCalendar/releases/download/v#{version}/AgentCalendar-#{version}-universal.zip"
  name "AgentCalendar"
  desc "Menu bar timeline of Claude Code, Codex and Antigravity quota windows"
  homepage "https://github.com/Stone01sr/AgentCalendar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "AgentCalendar.app"
  binary "#{appdir}/AgentCalendar.app/Contents/MacOS/AgentCalendar", target: "agentcalendar"

  # The app is ad-hoc signed (not notarized); drop the quarantine flag so Gatekeeper lets it launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/AgentCalendar.app"],
                   must_succeed: false
  end

  uninstall launchctl: "com.agentcalendar.collector",
            quit:      "com.agentcalendar.app"

  zap trash: [
    "~/.config/agent-calendar",
    "~/Library/Application Support/AgentCalendar",
    "~/Library/LaunchAgents/com.agentcalendar.collector.plist",
    "~/Library/Logs/AgentCalendar",
    "~/Library/Preferences/com.agentcalendar.app.plist",
  ]
end
