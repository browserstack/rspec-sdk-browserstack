RSpec.describe 'BStack demo shopping flow' do
  it 'adds a product to the cart' do
    driver.navigate.to 'https://bstackdemo.com/'
    wait = Selenium::WebDriver::Wait.new(timeout: 10)

    product_on_page = wait.until { driver.find_element(:xpath, '//*[@id="1"]/p') }.text
    driver.find_element(:xpath, '//*[@id="1"]/div[4]').click
    wait.until { driver.find_element(:class, 'float-cart__content').displayed? }

    product_in_cart = driver.find_element(
      :xpath, '//*[@id="__next"]/div/div/div[2]/div[2]/div[2]/div/div[3]/p[1]'
    ).text
    expect(product_in_cart).to eq(product_on_page)
  end
end
