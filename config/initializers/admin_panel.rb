Rails.application.config.after_initialize do
  if defined?(Spree::Admin::Config)
    Spree::Admin::Config.main_menu.insert_before(
      'users',
      ::SpreeMultiVendor::Admin::MainMenu::OrganizationBuilder.new.build
    )

    Spree::Admin::Config.tabs[:vendor] = ::SpreeMultiVendor::Admin::Tabs::VendorTabsBuilder.new.build
  end
end
