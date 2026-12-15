class ReleaseCli < Formula
  include Language::Python::Virtualenv

  desc "Cut release candidates and final versions for Maven, Gradle, sbt and Go projects"
  homepage "https://github.com/GutiNicolas/release-cli"
  url "https://github.com/GutiNicolas/release-cli/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "646e92dca14829cf472ce2c55dddd3e0ae97d56227fb297644311340f3657725"
  license "GPL-3.0-only"
  head "https://github.com/GutiNicolas/release-cli.git", branch: "main"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/release --version")
  end
end
