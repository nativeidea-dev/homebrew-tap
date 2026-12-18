cask "nativeidea" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "f354a7c47a62b828cda32425474d70cd487d80d47cc169935263fb65a99142b6",
         intel: "6a614e0e3898f3479d6bd1d960da647ad0107efbd4dff1142adef3c0b6a615e1"

  url "https://github.com/nativeidea-dev/nativeidea/releases/download/v#{version}/NativeIDEA-#{version}-macos-#{arch}.zip"
  name "NativeIDEA"
  desc "Native AI IDE built with Go and NSGo"
  homepage "https://github.com/nativeidea-dev/nativeidea"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "NativeIDEA.app"

  zap trash: [
    "~/Library/Application Support/local.nativeidea.workbench",
    "~/Library/Caches/local.nativeidea.workbench",
    "~/Library/Logs/local.nativeidea.workbench",
    "~/Library/Preferences/local.nativeidea.workbench.plist",
  ]
end
