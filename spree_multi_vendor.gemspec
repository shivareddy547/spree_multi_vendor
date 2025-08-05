Gem::Specification.new do |s|
  s.name        = 'spree_multi_vendor'
  s.version     = '3.0.0'
  s.summary     = 'Multi-vendor marketplace extension for Spree 5.0'
  s.description = 'Adds support for multiple vendors and marketplaces in Spree Commerce'
  s.license     = 'MIT'
  s.author      = 'Your Name'
  s.email       = 'you@example.com'
  s.homepage    = 'https://github.com/your-repo/spree_multi_vendor'

  s.required_ruby_version = '>= 3.2.0'

  # Spree 5.0 dependencies
  s.add_dependency 'spree_core', '~> 5.0'
  s.add_dependency 'spree_admin', '~> 5.0'
  s.add_dependency 'spree_storefront', '~> 5.0'
  s.add_dependency 'spree_api', '~> 5.0'

  # Rails 7.2+
  s.add_dependency 'rails', '>= 7.2.0'

  # ActiveStorage
  s.add_dependency 'image_processing', '~> 1.2'

  # Devise for authentication
  s.add_dependency 'devise', '~> 4.9'

  # Development & Testing
  s.add_development_dependency 'rspec-rails'
  s.add_development_dependency 'factory_bot_rails'
  s.add_development_dependency 'capybara'
  s.add_development_dependency 'sqlite3'

  # Files
  s.files = Dir['{app,config,db,lib}/**/*', 'MIT-LICENSE', 'Rakefile', 'README.md']
  s.test_files = Dir['spec/**/*']
end
