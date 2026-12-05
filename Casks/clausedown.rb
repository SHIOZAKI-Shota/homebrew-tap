cask "clausedown" do
  arch arm: "arm64", intel: "x64"

  version "0.13.2"
  sha256 arm:   "5afda3fe2c640d0147d5239135d8745f78e23734766ddd2c24b5a2d999cec41f",
         intel: "6548b56de7ec40f331743265617ec4e5be42e30ff6474ed0af3d5178cf0e94cb"

  url "https://github.com/SHIOZAKI-Shota/ClauseDown/releases/download/v#{version}/ClauseDown-#{version}-#{arch}.dmg",
      verified: "github.com/SHIOZAKI-Shota/ClauseDown/"
  name "ClauseDown"
  desc "Editor for legal documents written in Markdown and managed with Git"
  homepage "https://clausedown.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ClauseDown.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ClauseDown.app"]
  end

  zap trash: [
    "~/Library/Application Support/clausedown",
    "~/Library/Preferences/com.clausedown.app.plist",
    "~/Library/Saved Application State/com.clausedown.app.savedState",
  ]
end
