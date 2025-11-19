# frozen_string_literal: true
require "spec_helper"
require "capybara/dsl"

RSpec.describe "My Demo App - Cart Flow", type: :feature do
  include Capybara::DSL

  def open_menu
    find(:accessibility_id, 'open menu', wait: 10).click
  end

  def go_to_login
    open_menu
    find(:accessibility_id, "menu item log in", wait: 10).click
  end

  def ensure_logged_in
    open_menu
    go_to_login
    expect(page).not_to have_selector(:accessibility_id, "Login button", wait: 5)
  end

  before(:each) do
    Capybara.current_driver = :android_app
    # Login
    go_to_login
    find(:accessibility_id, "Username input field").send_keys("bob@example.com")
    find(:accessibility_id, "Password input field").send_keys("10203040")
    find(:accessibility_id, "Login button").click
    expect(page).to have_selector(:accessibility_id, "Login button", wait: 10)
  end

  it "adds a product to cart" do
    open_menu
    find(:accessibility_id, "menu item catalog", wait: 10).click
    expect(page).to have_selector(:accessibility_id, "products screen", wait: 10)
    find(:uiautomator, 'new UiSelector().className("android.widget.ImageView").instance(4)', wait: 10).click
    find(:accessibility_id, "Add To Cart button", wait: 10).click
    find(:accessibility_id, "cart badge", wait: 10).click
    expect(page).to have_selector(:uiautomator, 'new UiSelector().text("My Cart")', wait: 10)
    expect(page).to have_selector(:accessibility_id, 'product row', wait: 10)
  end

  it "completes checkout flow" do
    find(:accessibility_id, "menu item catalog", wait: 10).click
    expect(page).to have_selector(:accessibility_id, "products screen", wait: 10)
    find(:uiautomator, 'new UiSelector().className("android.widget.ImageView").instance(4)', wait: 10).click
    find(:accessibility_id, "Add To Cart button", wait: 10).click
    find(:accessibility_id, "cart badge", wait: 10).click
    expect(page).to have_selector(:uiautomator, 'new UiSelector().text("My Cart")', wait: 10)
    expect(page).to have_selector(:accessibility_id, 'product row', wait: 10)
    find(:accessibility_id, "TODO-ADD-TO-CART", wait: 10).click
    find(:accessibility_id, "TODO-CART", wait: 10).click

    # === Checkout adımları ===
    find(:accessibility_id, "Proceed To Checkout button", wait: 10).click

    # TODO: Ad/Soyad/Adres input locator’ları
    find(:accessibility_id, "Full Name* input field", wait: 10).send_keys("Test User")
    find(:accessibility_id, "Address Line 1* input field").send_keys("umraniye")
    find(:accessibility_id, "City* input field").send_keys("Istanbul")
    find(:accessibility_id, "Zip Code* input field").send_keys("34000")
    find(:accessibility_id, "Country* input field").send_keys("Turkiye")

    # TODO: Ödeme → Review → Place Order butonları
    find(:accessibility_id, "To Payment button").click
    find(:accessibility_id, "Full Name* input field", wait: 10).send_keys("Test User")
    find(:accessibility_id, "Card Number* input field", wait: 10).send_keys("4111111111111111")
    find(:accessibility_id, "Expiration Date* input field", wait: 10).send_keys("01/01")
    find(:accessibility_id, "Security Code* input field", wait: 10).send_keys("123")

    find(:accessibility_id, "Review Order button").click
    find(:accessibility_id, "Place Order button").click

    # TODO: Başarı ekranı locator’u (örn. “checkout complete screen”)
    expect(page).to have_selector(:uiautomator, 'new UiSelector().text("Checkout Complete")', wait: 10)
  end
end
