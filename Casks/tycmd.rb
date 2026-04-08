cask "tycmd" do
  version "0.9.9"
  sha256 "4f4830a574ffa23622e15823734743ec79cc603123bce64c9d4b07714f6d94d6"

  url "https://github.com/Koromix/tytools/releases/download/v#{version}/tytools_#{version}_osx.dmg",
      verified: "github.com/Koromix/tytools/"
  name "tycmd"
  desc "Command-line tool to manage Teensy boards"
  homepage "https://koromix.dev/tytools"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "tycmd"

  zap trash: "~/Library/Preferences/org.koromix.tycmd.plist"

  caveats do
    requires_rosetta
  end
end
