require 'spree_core'
require 'spree_admin'
require 'spree_emails'
require 'spree_multi_vendor/engine'
require 'spree_multi_vendor/version'
require 'spree_extension'
require 'deface'

module SpreeMultiVendor
  def self.vendorized_models
    SpreeMultiVendor::Config[:vendorized_models].map(&:classify).map do |class_name|
      "::Spree::#{class_name}".safe_constantize
    end.compact.uniq
  end
end
