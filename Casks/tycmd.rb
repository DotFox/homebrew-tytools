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

  # Strip the Gatekeeper quarantine attribute that Homebrew propagates
  # from the downloaded DMG. Without this, macOS blocks the unsigned
  # upstream binary on first run with a "tycmd cannot be verified"
  # dialog. The sha256 stanza above already gives us tamper detection.
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-d", "com.apple.quarantine", staged_path/"tycmd"],
                   must_succeed: false,
                   print_stderr: false
  end

  zap trash: "~/Library/Preferences/org.koromix.tycmd.plist"

  caveats do
    requires_rosetta
  end
end
