class OrderMailer < ApplicationMailer
  default from: "Sam Ruby <depot@example.com>"

  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.received.subject
  #
  def received(order)
    @order = Order.eager_load(:user, line_items: {product: { images_attachments: :blob }}).find(order.id)

    locale = {
      "english" => :en,
      "spanish" => :es
    }.fetch(order.user.preferred_language, I18n.default_locale)

    I18n.with_locale(locale) do

      @order.line_items.each do |item|
        item.product.images.each_with_index do |img, index|
          if index.zero?
            attachments.inline[ "#{item.id}_#{img.filename}" ] = {
              mime_type: img.content_type,
              content: img.download
            }
          else
            attachments[ "#{item.id}_#{img.filename}" ] = {
              mime_type: img.content_type,
              content: img.download
            }
          end
        end
      end

      mail(
        to: order.email,
        subject: I18n.t("order_mailer.received.subject")
      )
    end
  end

  def orders_summary(user)
    @user = user
    @orders = user.orders.includes(line_items: :product)

    locale = {
      "english" => :en,
      "spanish" => :es
    }.fetch(user.preferred_language, I18n.default_locale)

    I18n.with_locale(locale) do
      mail(
        to: user.email,
        subject: I18n.t("order_mailer.orders_summary.subject")
      )
    end
  end

  def shipped(order)
    @order = order
    mail to: order.email, subject: "Pragmatic Store Order Shipped"
  end
end
