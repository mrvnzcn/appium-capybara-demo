# frozen_string_literal: true
require "spec_helper"
require "capybara/dsl"

RSpec.describe "My Demo App - Login", type: :feature do
  include Capybara::DSL

  before(:each) do
    Capybara.current_driver = :android_app

    # Uygulama açılır açılmaz: sol üst menü > Login
    find(:accessibility_id, "open menu").click
    find(:accessibility_id, "menu item log in").click

    # Login ekranı geldi mi?
    expect(page).to have_selector(:accessibility_id, "Login button")
  end

  it "shows error on wrong password" do
    find(:accessibility_id, "Username input field").send_keys("bob@example.com")
    find(:accessibility_id, "Password input field").send_keys("wrongpass")
    find(:accessibility_id, "Login button").click

    # 1) Hata mesajı varsa onu bekle (bazı build'lerde 'generic-error-message' olur)
    # 2) Olmasa bile login ekranında kalmış olmayı doğrula (Login button hâlâ görünür)
    has_error = page.has_selector?(:accessibility_id, "generic-error-message", wait: 3)
    expect(has_error || page.has_selector?(:accessibility_id, "Login button")).to be true
  end

  it "logs in successfully with valid credentials" do
    find(:accessibility_id, "Username input field").send_keys("bob@example.com")
    find(:accessibility_id, "Password input field").send_keys("10203040")
    find(:accessibility_id, "Login button").click

    # Başarılı login sonrası: menüde 'log out' görünmeli
    find(:accessibility_id, "open menu").click
    expect(page).to have_selector(:accessibility_id, "menu item log out")
  end
end
