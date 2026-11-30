cask "printroom" do
  version "0.1.4"
  sha256 "c1dd591ac9f54d3ec9201378e87b758c5347f7c8ca4ca5d75ce33f150df066f7"

  # The source repository is private, so the download uses the GitHub API
  # with a token. The number is the id of the release asset. When the
  # repository is public, use the release URL and remove the headers:
  #   https://github.com/dashpes/printroom/releases/download/v#{version}/Printroom-#{version}-universal.zip
  url "https://api.github.com/repos/dashpes/printroom/releases/assets/811414319",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")}",
      ]
  name "Printroom"
  desc "Markdown viewer and editor for reports"
  homepage "https://github.com/dashpes/printroom"

  app "Printroom.app"

  zap trash: [
    "~/Library/Caches/com.danielashpes.printroom",
    "~/Library/WebKit/com.danielashpes.printroom",
  ]
end
