class OrderMailer < ApplicationMailer
  default from: "Sam Ruby <depot@example.com>"

  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.received.subject
  #
  def received(order)
    @order = order

    # @order.line_items.each do |item|
    #   item.product.images.each do |img|
    #     attachments[img.filename.to_s] = {
    #         mime_type: img.content_type,
    #         content: img.download
    #       }
    #   end
    # end

    mail to: order.email, subject: "Pragmatic Store Order Confirmation"
  end

  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.order_mailer.shipped.subject
  #
  def shipped(order)
    @order = order
    mail to: order.email, subject: "Pragmatic Store Order Shipped"
  end
end
