cask "nativeidea" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "c59bf47f371b6c57a7514d02d24cb03bf51a143f2262227beeb4a87e00bbd859",
         intel: "57b205b10d9247ee24788fa205bffbe953fd631d3ed282b676fb786c9c029228"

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
