task default: :sample

desc 'Run the sample test on BrowserStack'
task :sample do
  sh 'bundle exec browserstack-sdk exec rspec spec/sample_spec.rb'
end

desc 'Run the BrowserStack Local test'
task :local do
  sh 'bundle exec browserstack-sdk exec rspec spec/local_spec.rb'
end
