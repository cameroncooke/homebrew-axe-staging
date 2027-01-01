class Axe < Formula
  desc "CLI tool for interacting with iOS Simulators via accessibility and HID APIs"
  homepage "https://github.com/cameroncooke/AXe"
  url "https://github.com/cameroncooke/AXe/releases/download/staging-main-221-0e5fcca/AXe-macOS-homebrew-staging-main-221-0e5fcca.tar.gz"
  version "0.0.0-staging.221"
  sha256 "d8712fd93cf04ca0fc6844d8484e99719040ec7f2d66ac7466092ff5c0e88a2f"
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
