# frozen_string_literal: true
require "spec_helper"
require "capybara/dsl"

RSpec.describe "Mobil Web - Smoke", type: :feature do
  include Capybara::DSL

  it "opens example.com and sees the heading" do
    visit "https://example.com"
    expect(page).to have_content(/Example Domain/i)
  end
end
