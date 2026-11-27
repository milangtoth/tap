class Moodledlp < Formula
  include Language::Python::Shebang

  desc "Download Moodle course files, assignment briefs and course-page text"
  homepage "https://github.com/milangtoth/moodledlp"
  url "https://github.com/milangtoth/moodledlp/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "94c24a858bf6c27786aa3396b9e02f15aafe8b192e0813547546865402130ef3"
  license "MIT"

  depends_on "python@3.14"

  def install
    rewrite_shebang detected_python_shebang, "moodledlp.py"
    libexec.install "moodledlp.py"
    chmod 0755, libexec/"moodledlp.py"
    bin.install_symlink libexec/"moodledlp.py" => "moodledlp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moodledlp --version")
    assert_match "no Moodle site set up yet", shell_output("#{bin}/moodledlp 2>&1", 1)
  end
end
