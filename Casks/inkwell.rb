cask "inkwell" do
  version "0.1.0"
  sha256 "a6df1ea74eb1285acd8ecc6105646935c4e57bc0f6a54d8ef38176b1b6dd9a94"

  # The source repository is private, so the download uses the GitHub API
  # with a token. The number is the id of the release asset. When the
  # repository is public, use the release URL and remove the headers:
  #   https://github.com/dashpes/inkwell/releases/download/v#{version}/Inkwell-#{version}-universal.zip
  url "https://api.github.com/repos/dashpes/inkwell/releases/assets/780625994",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")}",
      ]
  name "Inkwell"
  desc "Markdown viewer and editor for reports"
  homepage "https://github.com/dashpes/inkwell"

  app "Inkwell.app"

  # The app is not signed with a Developer ID, so macOS refuses a copy that
  # has the quarantine flag. Remove this block when the app is notarized.
  # Homebrew shows a warning for `postflight`: the block is deprecated, and
  # its replacement, `postflight_steps`, has no step that removes the flag.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Inkwell.app"]
  end

  zap trash: [
    "~/Library/Caches/com.danielashpes.inkwell",
    "~/Library/WebKit/com.danielashpes.inkwell",
  ]
end
