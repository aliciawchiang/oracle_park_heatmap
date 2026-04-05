require 'rails_helper'

RSpec.describe SectionMapper do
  describe ".map" do
    it "maps Section 101 coordinates correctly" do
      expect(SectionMapper.map(210, 185)).to eq(101)
    end

    it "maps bleacher Section 136 coordinates correctly" do
      expect(SectionMapper.map(70, 120)).to eq(136)
    end

    it "returns nil for coordinates outside all sections" do
      expect(SectionMapper.map(0, 0)).to be_nil
    end

    it "returns nil for dead center gap" do
      expect(SectionMapper.map(125, 50)).to be_nil
    end
  end
end
