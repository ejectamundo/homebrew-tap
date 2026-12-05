class Ejectamundo < Formula
  desc "Menu bar eject button that only appears when something is ejectable"
  homepage "https://github.com/ejectamundo/ejectamundo"
  url "https://github.com/ejectamundo/ejectamundo/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "7f0e3b3e2f8c7795e20cf0ba7eebc3cfc5b4dc24b3afb1e7ee69921b9100a46c"
  license "MIT"
  head "https://github.com/ejectamundo/ejectamundo.git", branch: "main"

  depends_on macos: :ventura

  uses_from_macos "swift" => :build

  def install
    # SwiftPM's own sandbox can't nest inside Homebrew's build sandbox.
    system "./build-app.sh", "--disable-sandbox"
    prefix.install "Ejectamundo.app"
  end

  service do
    run opt_prefix/"Ejectamundo.app/Contents/MacOS/ejectamundo"
    keep_alive false
    log_path var/"log/ejectamundo.log"
    error_log_path var/"log/ejectamundo.log"
  end

  def caveats
    <<~EOS
      If you previously installed Ejectamundo with its install.sh script,
      run that repo's uninstall.sh first, or you'll get two eject icons.

      Ejectamundo.app lives in Homebrew's prefix, so Spotlight and Finder
      may not list it. To make it show up in ~/Applications:
        ln -sf #{opt_prefix}/Ejectamundo.app ~/Applications/Ejectamundo.app
    EOS
  end

  test do
    plist = prefix/"Ejectamundo.app/Contents/Info.plist"
    assert_predicate prefix/"Ejectamundo.app/Contents/MacOS/ejectamundo", :executable?
    assert_equal version.to_s,
      shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' #{plist}").strip
  end
end
