# typed: false
# frozen_string_literal: true

class Dart < Formula
  desc "SDK"
  homepage "https://dart.dev"

  head do
    version "3.15.0-210.0.dev" # dev
    if OS.mac? && Hardware::CPU.intel?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-macos-x64-release.zip"
      sha256 "15a43736b87e435c7b9a442b84c7dc32b2721961d0dd1cef41c84b782adc7f30"
    elsif OS.mac? && Hardware::CPU.arm?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-macos-arm64-release.zip"
      sha256 "81ba224476515229d0647b10b84212dafe7b1b092d6f23a8dbef496e9c26102b"
    elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-linux-x64-release.zip"
      sha256 "e4663d590121d1c4ed33bc77d50a7f74e4aa79113c68366dd3781c8f90ec1bcf"
    elsif OS.linux? && Hardware::CPU.arm?
      if Hardware::CPU.is_64_bit?
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-linux-arm64-release.zip"
        sha256 "673f18e8da0ece3315e95f1e12ceb2bbe4e6a1d3fbe82a33d8268f2ef0e3bf0a"
      else
        url "https://storage.googleapis.com/dart-archive/channels/dev/release/3.15.0-210.0.dev/sdk/dartsdk-linux-arm-release.zip"
        sha256 "8ac872cb2bfacaf0eccac34a556beb8da3abce2d14e4044da53826b87d4864a5"
      end
    end
  end

  conflicts_with "dart-beta", because: "dart-beta ships the same binaries"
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
