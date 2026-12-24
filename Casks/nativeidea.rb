cask "nativeidea" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "15154769e39491a67d8c6712b41e3cfe02e1c23f3967fafe2f4e6ba5a8451869",
         intel: "2688a35864a9d350a433ef7340e47aae551e7034388d38d28d43f8e1d0f39e19"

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
