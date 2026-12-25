# typed: strict
# frozen_string_literal: true

# Homebrew formula for the mac-devices command-line tool.
class MacDevices < Formula
  desc "List physical and virtual devices, such as cameras, disks and displays"
  homepage "https://github.com/jftuga/mac-devices"
  url "https://github.com/jftuga/mac-devices/releases/download/v0.4.0/mac-devices_v0.4.0.tar.xz"
  version "0.4.0"
  sha256 "4f19b7098fef7460b891c05f952d95b9653667ef902c15d89520598d56566c89"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "mac-devices"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mac-devices --version")
  end
end
