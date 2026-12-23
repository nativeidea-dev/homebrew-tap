cask "nativeidea" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "3df665554bb585a43ebfc9983d172669424914196f11e8058c5e4118ea10caf6",
         intel: "a9f01120e6229b69f1e7d57543a60414fb3081a00587fdd843337dce19289056"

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
