cask "printroom" do
  version "0.1.5"
  sha256 "1492316c41db72821e6aea85cbf5d16a25523fb0a466f04085374cbfcfa40f00"

  url "https://github.com/dashpes/printroom/releases/download/v#{version}/Printroom-#{version}-universal.zip"
  name "Printroom"
  desc "Markdown viewer and editor for reports"
  homepage "https://github.com/dashpes/printroom"

  app "Printroom.app"

  zap trash: [
    "~/Library/Caches/com.danielashpes.printroom",
    "~/Library/WebKit/com.danielashpes.printroom",
  ]
end
