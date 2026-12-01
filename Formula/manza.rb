# typed: false
# frozen_string_literal: true

class Manza < Formula
  desc "Command-line interface for the Manza API"
  homepage "https://github.com/getmanza/cli"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getmanza/cli/releases/download/v#{version}/manza-darwin-arm64"
      sha256 "0e67ef491074ce5979c4f4da4cf1f4ec275c93abdebb8b6b689b98bd06564fe9"
    end
    on_intel do
      url "https://github.com/getmanza/cli/releases/download/v#{version}/manza-darwin-x64"
      sha256 "19a3c5ed2214e5965f00eda02f63e3e55462e8a10bc70affd92e9206eb69dbaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getmanza/cli/releases/download/v#{version}/manza-linux-arm64"
      sha256 "2c15b5c17ee0cde6223b2a0db80b621b02280b2f3bcc06827ab87ff68d6189a0"
    end
    on_intel do
      url "https://github.com/getmanza/cli/releases/download/v#{version}/manza-linux-x64"
      sha256 "31246b6d2bdce64be21260dcd9d4e1ceb59ece74a0b54885e0b01732fdbb0240"
    end
  end

  def install
    binary = case
             when OS.mac? && Hardware::CPU.arm? then "manza-darwin-arm64"
             when OS.mac? && Hardware::CPU.intel? then "manza-darwin-x64"
             when OS.linux? && Hardware::CPU.arm? then "manza-linux-arm64"
             when OS.linux? && Hardware::CPU.intel? then "manza-linux-x64"
             end
    bin.install binary => "manza"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/manza --version")
  end
end
