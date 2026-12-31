class Axe < Formula
  desc "CLI tool for interacting with iOS Simulators via accessibility and HID APIs"
  homepage "https://github.com/cameroncooke/AXe"
  url "https://github.com/cameroncooke/AXe/releases/download/staging-main-217-ce643d4/AXe-macOS-homebrew-staging-main-217-ce643d4.tar.gz"
  version "0.0.0-staging.217"
  sha256 "18f46ed71e7729f4b37dbe150fd170202b98faaeec3c32d6845c88d057cf9bd3"
  license "GPL-3.0-only"

  depends_on macos: :sonoma

  def install
    libexec.install "axe", "Frameworks", "AXe_AXe.bundle", "AXeVPN"
    bin.write_exec_script libexec/"axe"
  end

  # The archive ships unsigned; sign the frameworks and the Wireless Bridge's programs, then the
  # executable that loads and runs them.
  post_install_steps do
    run "/usr/bin/codesign", args: [
      "--force", "--sign", "-", "--timestamp=none",
      "{{libexec}}/Frameworks/FBControlCore.framework",
      "{{libexec}}/Frameworks/FBSimulatorControl.framework",
      "{{libexec}}/AXeVPN/axe-vpn-host",
      "{{libexec}}/AXeVPN/axe-vpn-stack",
      "{{libexec}}/AXeVPN/axe-pair-listen",
      "{{libexec}}/axe"
    ]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axe --version")
  end
end
