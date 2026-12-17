cask "iolite-browser" do
  version "0.9.1"
  sha256 "b254fabba09fb2410176d6f30e7322b538ff77190c84cb296b2c8e1e8674d10c"

  url "https://github.com/CrimsonWorks-Inc/agent-vault/releases/download/v#{version}/iolite-browser-#{version}.dmg"
  name "ioLite Browser"
  desc "Chromium that browses only through agent-vault, with ioLite Guardian built in"
  homepage "https://github.com/CrimsonWorks-Inc/agent-vault/blob/main/docs/iolite-browser.md"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"
  depends_on formula: "crimsonworks-inc/tap/agent-vault"

  app "ioLite Browser.app"

  zap trash: [
    "~/Library/Application Support/ioLite Browser",
    "~/Library/Preferences/com.iolitelabs.agentvault.browser.plist",
  ]

  caveats <<~EOS
    ioLite Browser runs only through agent-vault: it opens once the vault's
    daemon is running (`agent-vault setup`, if it is not set up yet).

    The app is not notarized yet, so macOS will not open this copy. Replace
    it with a checked copy that opens (after each upgrade, too):

      agent-vault browser install

    Upgrading later, the browser and the vault together (quit the browser
    first; an upgrade never quits it):

      brew upgrade && agent-vault upgrade && agent-vault browser upgrade
  EOS
end
