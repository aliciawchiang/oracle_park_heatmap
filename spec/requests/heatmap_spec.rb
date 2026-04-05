require 'rails_helper'

RSpec.describe "Heatmaps", type: :request do
  describe "GET /heatmap" do
    it "returns http success" do
      get "/heatmap"
      expect(response).to have_http_status(:success)
    end
  end
end
