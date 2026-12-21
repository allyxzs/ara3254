require "./spec_helper"

describe Ara3254 do
  it "calculates the deterministic demo" do
    r = Ara3254.demo
    r[0].should be_close(418.6, 0.01)
    r[1].should be_close(210.0, 0.01)
    r[2].should be_close(322.0, 0.01)
    r[3].should be_close(209.3, 0.01)
  end

  it "applies the variant factor" do
    Ara3254.calculate(112.0, 6.0, 35.0, 30.0, 3)[0].should be_close(606.97, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3254.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3254.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3254::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3254::NAME_PT)
    page.should contain(Ara3254::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "renders a deterministic chart" do
    Ara3254.grafico_svg.should eq(Ara3254.grafico_svg)
    Ara3254.grafico_svg.should contain("<svg")
  end
end
