# frozen_string_literal: true
require "capybara"
require "appium_capybara"

DEVICE_NAME = "emulator-5554"  # adb devices çıktına göre güncelle
APPIUM_URL  = "http://127.0.0.1:4723"  # <-- /wd/hub YOK

Capybara.register_driver(:android_chrome) do |app|
  appium_lib_opts = { server_url: APPIUM_URL }

  caps = {
    platformName: "Android",                      # W3C standard key (prefixsiz)
    "appium:deviceName" => DEVICE_NAME,           # Appium vendor keys (prefixli)
    "appium:automationName" => "UiAutomator2",
    "appium:browserName" => "Chrome",
    "appium:noReset" => false,
    "appium:chromedriverAutodownload" => true,    # Sürümler otomatik eşlensin
    "appium:chromedriverExecutableDir" => "C:/Users/HP/chromedrivers/134.0.6998.130/chromedriver-win64"

  }

  Appium::Capybara::Driver.new(
    app,
    appium_lib: appium_lib_opts,
    caps: caps
  )
end

Capybara.default_driver = :android_chrome
Capybara.run_server = false
Capybara.default_max_wait_time = 10

# === Native App Driver (Sauce Labs My Demo App) ===
Capybara.register_driver(:android_app) do |app|
  appium_lib_opts = { server_url: APPIUM_URL }

  caps = {
    platformName: "Android",
    "appium:deviceName" => DEVICE_NAME,
    "appium:automationName" => "UiAutomator2",
    "appium:app" => File.expand_path("../app/mydemo.apk", __dir__),
    "appium:autoGrantPermissions" => true,
    "appium:newCommandTimeout" => 120
  }

  Appium::Capybara::Driver.new(
    app,
    appium_lib: appium_lib_opts,
    caps: caps
  )
end

