namespace :orders do
  desc "Send consolidated order summary emails to all users"

  task send_summaries: :environment do
    User.find_each do |user|

      next unless user.orders.exists?

      puts "Sending order summary to #{user.email}..."

      OrderMailer.orders_summary(user).deliver_now

      puts "Email sent to #{user.email}"
    end

    puts "All order summary emails have been processed!"
  end
end