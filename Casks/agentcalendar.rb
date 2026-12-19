cask "agentcalendar" do
  version "0.2.0"
  sha256 "30feea08f080831240a89664d6bc2876e387393adbb6ec6aa7070fca090a6c3f"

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
