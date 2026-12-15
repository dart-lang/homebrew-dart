# typed: false
# frozen_string_literal: true

class DartBeta < Formula
  desc "Beta SDK"
  homepage "https://dart.dev"
  version "3.15.0-235.1.beta" # beta

  conflicts_with "dart", because: "dart ships the same binaries"
  if OS.mac? && Hardware::CPU.intel?
    url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.1.beta/sdk/dartsdk-macos-x64-release.zip"
    sha256 "cf8e80c5ddf6a29970f5fc1575e62bf97a8297310993ba4cba7ed3504ecbdf01"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.1.beta/sdk/dartsdk-macos-arm64-release.zip"
    sha256 "9f79ff254e8c9ccdef514afb26c7d6a33de7431e73434ee412af54ebde89ea20"
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.1.beta/sdk/dartsdk-linux-x64-release.zip"
    sha256 "f94a3570d44ff715772a132f50b602d5250c890e7f5b601b5ad2f8c7e8577c22"
  elsif OS.linux? && Hardware::CPU.arm?
    if Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.1.beta/sdk/dartsdk-linux-arm64-release.zip"
      sha256 "c9ddbd2c49cc1793a74e59bd76952ce4f9d1e1fbabd862b1df2684f421e50846"
    else
      url "https://storage.googleapis.com/dart-archive/channels/beta/release/3.15.0-235.1.beta/sdk/dartsdk-linux-arm-release.zip"
      sha256 "8526f83d863a7fe68603344faf87542fac00f07db24e5d13dc6c748b712987f0"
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
