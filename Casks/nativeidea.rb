cask "nativeidea" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "e7f496c16ecb1bc469faa13d06a700935f7c3c0448ed5b75c1241631634209c0",
         intel: "3437a1bf972ac4e06577b77ea18cd3895fce19d029fbae45b6e8b2c9260c2a76"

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
