# typed: false
# frozen_string_literal: true

class DartAT3144 < Formula
  desc "SDK"
  homepage "https://dart.dev"

  keg_only :versioned_formula
  if OS.mac? && Hardware::CPU.intel?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-macos-x64-release.zip"
    sha256 "98a3bd08841337bba469b362f9051f65355bbd82031cbcc7000fccaf4b9c4a56"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-macos-arm64-release.zip"
    sha256 "8f90ada4add20fd8adcccc5655b69f8034429de824f56610d9dc1293ff322f51"
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-linux-x64-release.zip"
    sha256 "182f6749b1e8c5e3dd7befbed531e0ef99b63f6880b4caba99f6719b503d5070"
  elsif OS.linux? && Hardware::CPU.arm?
    if Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-linux-arm64-release.zip"
      sha256 "be4cb7cfdcd6902e470ce964ade174194a6f5bbdff6eab4fc3fe163343088e40"
    else
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/sdk/dartsdk-linux-arm-release.zip"
      sha256 "ccdb79e8c7dbee7abbed2b89c273b4a31404e25e815be7a32a452a754d8053fe"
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
