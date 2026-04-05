class SplashHitsController < ApplicationController
  def index
    @splash_hits = SplashHit.chronological

    if @splash_hits.empty?
      seed_splash_hits
      @splash_hits = SplashHit.chronological
    end
  end

  private

  def seed_splash_hits
    hits = [
      { batter_name: "Barry Bonds",      game_date: "2001-05-13", season: 2001, distance: 451.0, pitcher_name: "Terry Adams" },
      { batter_name: "Barry Bonds",      game_date: "2001-06-14", season: 2001, distance: 435.0, pitcher_name: "Jason Jennings" },
      { batter_name: "Barry Bonds",      game_date: "2002-04-11", season: 2002, distance: 440.0, pitcher_name: "Odalis Perez" },
      { batter_name: "Barry Bonds",      game_date: "2003-05-18", season: 2003, distance: 420.0, pitcher_name: "Shawn Estes" },
      { batter_name: "Bengie Molina",    game_date: "2008-07-04", season: 2008, distance: 410.0, pitcher_name: "Chad Billingsley" },
      { batter_name: "Pablo Sandoval",   game_date: "2010-09-12", season: 2010, distance: 430.0, pitcher_name: "Clayton Kershaw" },
      { batter_name: "Buster Posey",     game_date: "2012-05-25", season: 2012, distance: 415.0, pitcher_name: "Mat Latos" },
      { batter_name: "Hunter Pence",     game_date: "2013-07-22", season: 2013, distance: 422.0, pitcher_name: "Paul Maholm" },
      { batter_name: "Brandon Belt",     game_date: "2015-06-01", season: 2015, distance: 418.0, pitcher_name: "Zack Greinke" },
      { batter_name: "Madison Bumgarner", game_date: "2016-09-21", season: 2016, distance: 408.0, pitcher_name: "Trevor Williams" },
      { batter_name: "Evan Longoria",    game_date: "2018-05-08", season: 2018, distance: 425.0, pitcher_name: "Patrick Corbin" },
      { batter_name: "Mike Yastrzemski", game_date: "2019-09-03", season: 2019, distance: 412.0, pitcher_name: "Caleb Smith" },
      { batter_name: "Brandon Crawford", game_date: "2021-07-18", season: 2021, distance: 416.0, pitcher_name: "Ryan Weathers" },
      { batter_name: "LaMonte Wade Jr.", game_date: "2021-09-08", season: 2021, distance: 419.0, pitcher_name: "Adrian Morejon" },
      { batter_name: "Joc Pederson",     game_date: "2021-09-14", season: 2021, distance: 433.0, pitcher_name: "Blake Treinen" },
      { batter_name: "Wilmer Flores",    game_date: "2022-08-11", season: 2022, distance: 411.0, pitcher_name: "Tyler Anderson" },
      { batter_name: "J.D. Davis",       game_date: "2023-04-22", season: 2023, distance: 409.0, pitcher_name: "Lance Lynn" },
      { batter_name: "Matt Chapman",     game_date: "2024-05-17", season: 2024, distance: 427.0, pitcher_name: "Ranger Suarez" }
    ]
    SplashHit.insert_all(hits.map { |h| h.merge(created_at: Time.now, updated_at: Time.now) })
  end
end
