cask "embercharge" do
  version "2.5.1"
  sha256 "1d7bea3a29bc3709278a5e66283e995afeb3e6f3aa126e5f22f82c98c485b7cf"

  url "https://github.com/cha-afk/Embercharge/releases/download/v#{version}/Embercharge-#{version}.dmg"
  name "Embercharge"
  desc "Menu bar battery app with a charge limit and a 24-hour dial"
  homepage "https://github.com/cha-afk/Embercharge"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Embercharge.app"

  uninstall quit: "local.embercharge"

  # The helper puts the Mac's limit back to 100% before it is removed.
  zap launchctl: "local.embercharge.helper",
      script:    {
        executable:   "/Library/PrivilegedHelperTools/local.embercharge.helper",
        args:         ["--reset"],
        sudo:         true,
        must_succeed: false,
      },
      delete:    [
        "/Library/Application Support/Embercharge",
        "/Library/LaunchDaemons/local.embercharge.helper.plist",
        "/Library/PrivilegedHelperTools/local.embercharge.helper",
      ],
      trash:     [
        "~/Library/Application Support/Embercharge",
        "~/Library/Preferences/local.embercharge.plist",
      ]

  caveats <<~EOS
    Embercharge isn't signed with a paid Apple developer account yet. The first time
    you open it, macOS asks you to allow it in System Settings > Privacy & Security.

    To remove it completely, including the charge limit helper, either click
    Remove… next to "Charge limit helper" in Embercharge's Settings first, or run:
      brew uninstall --zap embercharge
  EOS
end
