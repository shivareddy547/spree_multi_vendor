class Spree::VendorAbility
  include CanCan::Ability

  def initialize(user)
    return unless user.respond_to?(:vendors)

    @vendor_ids = user.vendors.active.ids
    return if @vendor_ids.empty?

    # Allow vendor users to access the admin dashboard
    can :admin, :all

    # Allow general management but scoped via helper method
    restrict_to_vendor_scope
  end

  private

  def restrict_to_vendor_scope
    # Products and Variants
    can :manage, Spree::Product, vendor_id: @vendor_ids
    can :manage, Spree::Variant, vendor_id: @vendor_ids

    # Orders (only vendor-related)
    if Spree::Order.reflect_on_association(:vendor)
      can :manage, Spree::Order, vendor_id: @vendor_ids
    elsif Spree::LineItem.reflect_on_association(:vendor)
      can :manage, Spree::Order, line_items: { vendor_id: @vendor_ids }
    elsif Spree::Product.reflect_on_association(:vendor)
      can :manage, Spree::Order, line_items: { product: { vendor_id: @vendor_ids } }
    elsif Spree::Variant.reflect_on_association(:vendor)
      can :manage, Spree::Order, line_items: { variant: { vendor_id: @vendor_ids } }
    end

    # Stock Locations, Items, Movements
    can :manage, Spree::StockLocation, vendor_id: @vendor_ids
    can :manage, Spree::StockItem, stock_location: { vendor_id: @vendor_ids }
    can :manage, Spree::StockMovement, stock_item: { stock_location: { vendor_id: @vendor_ids } }

    # Shipping Methods (if vendors own them)
    can :manage, Spree::ShippingMethod, vendor_id: @vendor_ids

    # Vendors themselves (cannot create new ones)
    can :manage, Spree::Vendor, id: @vendor_ids
    cannot :create, Spree::Vendor

    # Limit visibility of products/variants/orders from other vendors
    cannot :read, Spree::Product, vendor_id: !@vendor_ids
    cannot :read, Spree::Variant, vendor_id: !@vendor_ids
  end
end
