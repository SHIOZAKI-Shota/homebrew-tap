cask "clausedown" do
  arch arm: "arm64", intel: "x64"

  version "0.13.0"
  sha256 arm:   "62fe12384ed4d7f3015492dd7237a7683263bc0ce58ca26420609517d535daae",
         intel: "c1dd93ce1ccf1cee0db091b971d959a88ea4e83d38bef2b2c889151f05f16a2e"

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
