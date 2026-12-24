# typed: strict
# frozen_string_literal: true

# Homebrew formula for the mac-devices command-line tool.
class MacDevices < Formula
  desc "List physical and virtual devices, such as cameras, disks and displays"
  homepage "https://github.com/jftuga/mac-devices"
  url "https://github.com/jftuga/mac-devices/releases/download/v0.1.0/mac-devices_v0.1.0.tar.xz"
  version "0.1.0"
  sha256 "0ee348c65a137f8e9b6d26d04dfa7c30084ea6bf57dd084869cb95eed31e7481"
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
