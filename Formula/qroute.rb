class Qroute < Formula
  desc "Zero-hosting single-binary local smart search router"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-browser-search"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/hongkongkiwi-ai-lab/ai-browser-search.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "qroute"
    end
  end

  def caveats
    <<~EOS
      Quick start:
        qroute --version
        qroute doctor
        qroute serve

      Point your browser's custom search engine to:
        http://127.0.0.1:4190/?q=%s

      Privacy firewall blocks sensitive queries before any Stage 3 cloud LLM call.
    EOS
  end

  test do
    assert_match "qroute", shell_output("#{bin}/qroute --version")
    assert_match "doctor", shell_output("#{bin}/qroute --help")
  end
end
