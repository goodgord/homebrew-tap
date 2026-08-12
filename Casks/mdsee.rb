cask "mdsee" do
  version "1.0.0"
  sha256 "712b264a1512ef75ba110c4acbf538a632b50e1a1fc9f619184a3372e0d5e247"

  url "https://github.com/goodgord/mdsee/releases/download/v#{version}/MDSee-#{version}.zip"
  name "MDSee"
  desc "Quick Look markdown previews with a toggleable document graph"
  homepage "https://github.com/goodgord/mdsee"

  depends_on macos: ">= :ventura"

  app "MDSee.app"

  postflight do
    system_command "/usr/bin/qlmanage", args: ["-r"], must_succeed: false
  end

  caveats <<~EOS
    Press space on a .md file in Finder. If another markdown previewer
    still wins, pick MDSee under System Settings → General →
    Login Items & Extensions → Quick Look.
  EOS

  zap trash: [
    "~/Library/Containers/com.goodgord.MDSee",
    "~/Library/Containers/com.goodgord.MDSee.QuickLook",
  ]
end
