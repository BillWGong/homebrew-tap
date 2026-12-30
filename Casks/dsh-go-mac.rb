cask "dsh-go-mac" do
  version "2.4.0"
  sha256 "1ae261c01000b1e37e9da365092656ce329753100d434121874ef1cbb0a8fa19"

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
