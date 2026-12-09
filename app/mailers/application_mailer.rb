class ApplicationMailer < ActionMailer::Base
  default from: "support@example.com"

  before_action :set_process_id_header

  layout "mailer"

  private def set_process_id_header
    headers["X-SYSTEM-PROCESS-ID"] = Process.pid.to_s
  end
end
