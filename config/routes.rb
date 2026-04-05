Rails.application.routes.draw do
  root "heatmap#index"

  get "/heatmap", to: "heatmap#index", as: "heatmap"
  get "/heatmap/section", to: "heatmap#section_detail"

  get "/splash_hits",     to: "splash_hits#index"
end
