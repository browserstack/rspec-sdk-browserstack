require 'selenium-webdriver'

# The BrowserStack SDK intercepts Selenium::WebDriver::Remote::Driver creation and
# supplies the hub URL and capabilities from browserstack.yml. The local hub URL and
# Chrome options below are placeholders; the SDK overrides them per platform.
module DriverHelper
  def driver
    @driver ||= Selenium::WebDriver.for(
      :remote,
      url: 'http://localhost:4444/wd/hub',
      options: Selenium::WebDriver::Options.chrome
    )
  end
end

RSpec.configure do |config|
  config.include DriverHelper

  config.after(:each) do
    @driver&.quit
    @driver = nil
  end
end
