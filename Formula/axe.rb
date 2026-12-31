class Axe < Formula
  desc "CLI tool for interacting with iOS Simulators via accessibility and HID APIs"
  homepage "https://github.com/cameroncooke/AXe"
  url "https://github.com/cameroncooke/AXe/releases/download/staging-main-214-2fc3b37/AXe-macOS-homebrew-staging-main-214-2fc3b37.tar.gz"
  version "0.0.0-staging.214"
  sha256 "aa0b58a2b0852f6e8c4909a56ddd76bcd32973e268f0f11956d3a30a6207d3be"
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
