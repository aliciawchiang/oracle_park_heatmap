require 'rails_helper'

RSpec.describe StatcastService do
  describe "#fetch_and_store" do
    let(:csv_content) do
      <<~CSV
        pitch_type,game_date,player_name,stand,events,launch_speed,launch_angle,hc_x,hc_y
        FF,2024-05-01,Juan Soto,L,home_run,105.2,28.0,70.0,120.0
        FF,2024-05-02,Mookie Betts,R,field_out,88.5,12.0,210.0,185.0
        FF,2024-05-03,Bad Row,L,field_out,,, ,
      CSV
    end

    before do
      allow(File).to receive(:exist?).and_return(true)
      allow(File).to receive(:read).and_return(csv_content)
    end

    it "imports valid rows and skips invalid ones" do
      expect {
        StatcastService.new(season: 2024).fetch_and_store
      }.to change(BattedBall, :count).by(2)
    end

    it "maps sections correctly for valid coordinates" do
      StatcastService.new(season: 2024).fetch_and_store
      sections = BattedBall.pluck(:section).compact
      expect(sections).not_to be_empty
    end

    it "skips rows with blank launch angle" do
      StatcastService.new(season: 2024).fetch_and_store
      expect(BattedBall.where(batter_name: "Bad Row").count).to eq(0)
    end
  end
end
