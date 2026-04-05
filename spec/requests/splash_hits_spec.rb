require 'rails_helper'

RSpec.describe "SplashHits", type: :request do
  describe "GET /splash_hits" do
    it "returns http success" do
      get "/splash_hits"
      expect(response).to have_http_status(:success)
    end
  end
end
