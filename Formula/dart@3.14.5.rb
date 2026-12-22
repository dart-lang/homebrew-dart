# typed: false
# frozen_string_literal: true

class DartAT3145 < Formula
  desc "SDK"
  homepage "https://dart.dev"

  keg_only :versioned_formula
  if OS.mac? && Hardware::CPU.intel?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-macos-x64-release.zip"
    sha256 "3a5bac17aa214cbfa33a0a8ece6152c81a17c39ecb92e1c783c852f6f66fde3c"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-macos-arm64-release.zip"
    sha256 "d2d889b38065b497a713ec766c88c73e2f057a3f47b0217b003e3aadcecbb57f"
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-linux-x64-release.zip"
    sha256 "a3adc63537fd9b84a3cc53bd3efff002f9360afb73ca9da6c43e1295e1b1051c"
  elsif OS.linux? && Hardware::CPU.arm?
    if Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-linux-arm64-release.zip"
      sha256 "7558b59d3e4c1155a18227a57cbeef7d03169037cb56c08a7e09dca0b80bf8f5"
    else
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.5/sdk/dartsdk-linux-arm-release.zip"
      sha256 "2d9b9631fff0ff097062bdfbea1c5bfb90105edbe36ba680663bf80c4998af21"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/dart"
    bin.write_exec_script Dir["#{libexec}/bin/{pub,dart?*}"].select { |f| File.executable?(f) }
  end

  def caveats
    <<~EOS
      Please note the path to the Dart SDK:
        #{opt_libexec}
    EOS
  end

  test do
    (testpath/"sample.dart").write <<~EOS
      void main() {
        print(r"test message");
      }
    EOS

    assert_equal "test message\n", shell_output("#{bin}/dart sample.dart")
  end
end
