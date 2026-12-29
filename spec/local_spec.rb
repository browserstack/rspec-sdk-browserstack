RSpec.describe 'BrowserStack Local' do
  it 'opens a page served through the Local tunnel' do
    driver.navigate.to 'http://bs-local.com:45454'
    expect(driver.title).to include('BrowserStack Local')
  end
end
