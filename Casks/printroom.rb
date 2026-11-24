cask "printroom" do
  version "0.1.3"
  sha256 "77476e372459e6afb8d10f3c659c3619dd53faf65aa42f4c63b615777514c8fc"

  # The source repository is private, so the download uses the GitHub API
  # with a token. The number is the id of the release asset. When the
  # repository is public, use the release URL and remove the headers:
  #   https://github.com/dashpes/printroom/releases/download/v#{version}/Printroom-#{version}-universal.zip
  url "https://api.github.com/repos/dashpes/printroom/releases/assets/785922857",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")}",
      ]
  name "Printroom"
  desc "Markdown viewer and editor for reports"
  homepage "https://github.com/dashpes/printroom"

  app "Printroom.app"

  # The app is not signed with a Developer ID, so macOS refuses a copy that
  # has the quarantine flag. Remove this block when the app is notarized.
  # Homebrew shows a warning for `postflight`: the block is deprecated, and
  # its replacement, `postflight_steps`, has no step that removes the flag.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Printroom.app"]
  end

  zap trash: [
    "~/Library/Caches/com.danielashpes.printroom",
    "~/Library/WebKit/com.danielashpes.printroom",
  ]
end
