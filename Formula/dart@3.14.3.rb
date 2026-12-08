# typed: false
# frozen_string_literal: true

class DartAT3143 < Formula
  desc "SDK"
  homepage "https://dart.dev"

  keg_only :versioned_formula
  if OS.mac? && Hardware::CPU.intel?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.3/sdk/dartsdk-macos-x64-release.zip"
    sha256 "13bc4393aa43429b98ba55aad0733bd4d71f2229d3e5db4b9c00988d312e62f5"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.3/sdk/dartsdk-macos-arm64-release.zip"
    sha256 "882db27e5f76ab2f7a40dee36884543bd6a5a26bf85d355387ff25ab74ee7844"
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.3/sdk/dartsdk-linux-x64-release.zip"
    sha256 "648ebde962aab334099dcb5f9bbbce7c58e7b89a343ae8b28290c9723bfabe02"
  elsif OS.linux? && Hardware::CPU.arm?
    if Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.3/sdk/dartsdk-linux-arm64-release.zip"
      sha256 "d461797668f5445d28ef31f2d500ad851498ddef75a180cb3deca5e7a2df6e9a"
    else
      url "https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.3/sdk/dartsdk-linux-arm-release.zip"
      sha256 "9c210f053e33fc0e73a78b8821dd22cd1634efd30c7b0158856237c95773b29a"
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
