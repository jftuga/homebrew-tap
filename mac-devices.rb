# typed: strict
# frozen_string_literal: true

# Homebrew formula for the mac-devices command-line tool.
class MacDevices < Formula
  desc "List physical and virtual devices, such as cameras, disks and displays"
  homepage "https://github.com/jftuga/mac-devices"
  url "https://github.com/jftuga/mac-devices/releases/download/v0.4.3/mac-devices_v0.4.3.tar.xz"
  version "0.4.3"
  sha256 "7e5817cfe120b77d4f740646d575e970ce52821c5d91f7c0963484be46c9a5af"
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
