cask "bloodcut" do
  version "0.1.0"
  sha256 "dd5b25beb61d8368a06fc3f618fd816d6c92c4f4237ac2ccc77f6d6aa39263ff"

  url "https://github.com/mneves75/bloodcut/releases/download/v#{version}/BloodCut-#{version}.dmg"
  name "BloodCut"
  desc "Fast native video clipper with simultaneous hover-to-preview cuts"
  homepage "https://github.com/mneves75/bloodcut"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\d+)?)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "BloodCut.app"

  uninstall quit: "dev.bloodcut.app"

  zap trash: "~/Library/Preferences/dev.bloodcut.app.plist"
end
