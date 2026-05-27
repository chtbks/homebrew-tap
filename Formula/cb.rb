class Cb < Formula
  desc "Chatbooks API command-line client"
  homepage "https://github.com/chtbks/cb_cli"
  url "https://api.github.com/repos/chtbks/cb_cli/releases/assets/431440752",
      using:   :nounzip,
      headers: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")}",
        "X-GitHub-Api-Version: 2022-11-28",
      ]
  version "1.0.3"
  sha256 "11b4d74aa8d1b8bfd6b8e9a535a852caf1e55a556556de2fff912dbe031fe673"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install cached_download => "cb"
  end

  test do
    ENV["CB_CONFIG_DIR"] = testpath/"config"
    ENV["CB_TOKEN_STORAGE"] = "file"

    assert_match version.to_s, shell_output("#{bin}/cb --version")
    output = shell_output("#{bin}/cb --json current")
    assert_match "\"environment\": \"dev\"", output
    assert_match "\"authenticated\": false", output
  end
end
