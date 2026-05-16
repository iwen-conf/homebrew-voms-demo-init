class VomsDemoInit < Formula
  desc "Generate a VOMS-style full-stack monorepo architecture demo"
  homepage "https://github.com/iwen-conf/voms-demo-init"
  url "https://github.com/iwen-conf/voms-demo-init/releases/download/v0.3.0/voms-demo-init-0.3.0.tgz"
  sha256 "78531a771ad0c84444d1dfcd7d819b81029b6adb8ab600f1e1fa4aec34b25157"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/voms-demo-init.mjs" => "voms-demo-init"
  end

  test do
    system bin/"voms-demo-init", "brew-smoke", "--dir", testpath/"brew-smoke"
    assert_path_exists testpath/"brew-smoke/AGENTS.md"
    assert_path_exists testpath/"brew-smoke/backend/FOLDER_INDEX.md"
    assert_match "Demo architecture commands", shell_output("make -C #{testpath}/brew-smoke help")
  end
end
