# RSpec with BrowserStack

[RSpec](https://rspec.info/) + [Selenium WebDriver](https://www.selenium.dev/documentation/webdriver/) sample that runs on [BrowserStack Automate](https://automate.browserstack.com/) using the [BrowserStack Ruby SDK](https://rubygems.org/gems/browserstack-ruby-sdk).

## Prerequisites

- A BrowserStack account (sign up for a free trial [here](https://www.browserstack.com/users/sign_up))
- Ruby 2.7 or later and Bundler

## Setup

1. Clone the repo:

   ```sh
   git clone https://github.com/browserstack/rspec-sdk-browserstack.git
   cd rspec-sdk-browserstack
   ```

2. Install dependencies:

   ```sh
   bundle install
   ```

3. Set your BrowserStack credentials as environment variables, or put them in `userName` and `accessKey` in `browserstack.yml`. You can find them on your [account settings](https://www.browserstack.com/accounts/settings) page.

   ```sh
   export BROWSERSTACK_USERNAME="YOUR_USERNAME"
   export BROWSERSTACK_ACCESS_KEY="YOUR_ACCESS_KEY"
   ```

## Run Sample Test

Runs the add-to-cart test on bstackdemo.com across the platforms listed in `browserstack.yml`:

```sh
bundle exec browserstack-sdk exec rspec spec/sample_spec.rb
```

or `bundle exec rake sample`.

## Run Local Test

Runs a test against `bs-local.com:45454` through BrowserStack Local. The SDK starts and stops the Local tunnel for you because `browserstackLocal: true` is set in `browserstack.yml`:

```sh
bundle exec browserstack-sdk exec rspec spec/local_spec.rb
```

or `bundle exec rake local`.

## Notes

- Platforms, parallels and build name are set in `browserstack.yml`; the SDK applies them without code changes.
- View your test results on the [Automate dashboard](https://automate.browserstack.com/).
- Understand how many parallel sessions you need with the [Parallel Test Calculator](https://www.browserstack.com/automate/parallel-calculator?ref=github).
