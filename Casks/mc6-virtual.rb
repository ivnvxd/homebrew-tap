# The Homebrew cask for the ivnvxd/tap tap. The release workflow fills in the version and the checksum.
cask "mc6-virtual" do
  version "0.4.2"
  sha256 "7fd376746b13ab82e9795cd1be0aa3bd9b8e11cbe1057ad2ffd372c3c4b4ce52"

  url "https://github.com/ivnvxd/mc6-virtual/releases/download/v#{version}/MC6-Virtual-#{version}.zip"
  name "MC6 Virtual"
  desc "On-screen MC6 Pro footswitch that plays a backup over virtual MIDI ports"
  homepage "https://github.com/ivnvxd/mc6-virtual"

  depends_on macos: :sonoma

  app "MC6 Virtual.app"

  zap trash: "~/Library/Preferences/digital.ivnvxd.mc6virtual.plist"

  caveats <<~EOS
    MC6 Virtual is not notarized by Apple, so macOS blocks the first launch.
    To allow it, open the app once, then open System Settings > Privacy & Security
    and click Open Anyway. Or remove the quarantine flag yourself:
      xattr -dr com.apple.quarantine "#{appdir}/MC6 Virtual.app"
  EOS
end
