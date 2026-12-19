cask "dsh-go-mac" do
  version "2.1.1"
  sha256 "dfc42d65bfc77d1326ceeb28c198c4254c9d3b7dc4948cbd2f6ca97cee8b52a9"

  url "https://github.com/BillWGong/dsh-go-mac/releases/download/v#{version}/dsh-go-mac-#{version}-macos-arm64.dmg",
      verified: "github.com/BillWGong/dsh-go-mac/"
  name "DSH Go Mac"
  desc "Desktop agent client for macOS built on the DSH Go ecosystem"
  homepage "https://dsh.billw.top/"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "DSH Go Mac.app"

  caveats <<~EOS
    This build is unsigned. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine "/Applications/DSH Go Mac.app"
  EOS
end
